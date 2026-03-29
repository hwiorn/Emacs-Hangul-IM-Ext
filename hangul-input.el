;;; hangul-input.el --- Hangul Input Method based on Online-HanGeul-IME -*- lexical-binding: t; -*-

;; Copyright (C) 2026  OpenCode

;; Author: Sisyphus
;; Keywords: i18n, hangul, input method

;;; Commentary:

;; This package ports the Online-HanGeul-IME logic to Emacs.
;; It supports standard Hangul composition (2-set, 3-set) and Ahnmatae (chording) input.
;;
;; Uses `register-input-method' + `input-method-function' (like built-in hangul.el),
;; with a self-contained input loop that works in both GUI and terminal mode.

;;; Code:

(require 'quail)
(require 'hangul-input-data)
(require 'hangul-input-automata)

(defgroup hangul-input nil
  "Hangul input method."
  :group 'leim)

(defcustom hangul-input-chording-delay 0.08
  "Delay in seconds for chording (Moachigi) input."
  :type 'number
  :group 'hangul-input)

(defcustom hangul-input-unpacked-mode nil
  "If non-nil, insert Jamos directly without composition (Pul-eo-sseu-gi)."
  :type 'boolean
  :group 'hangul-input)

(defcustom hangul-input-nfd-mode nil
  "If non-nil, compose syllables as NFD (Jamo sequence) instead of NFC (Cheot-Ga-Kkeut)."
  :type 'boolean
  :group 'hangul-input)

(defvar hangul-input-current-layout-name "2-KSX5002"
  "Current layout name.")

(defvar hangul-input--buffer nil
  "Buffer for currently pressed keys (for chording).")

(defvar hangul-input--automata-state nil
  "State for sequential automata (CHO JUNG JONG).")

(defvar hangul-input--help-text
  "Hangul Input Method (2-Set, 3-Set, Ahnmatae).
Use C-\\ to toggle.  M-x hangul-input-set-layout to change layout.")

;;; Layout management

(defun hangul-input-set-layout (name)
  "Set the current layout to NAME."
  (interactive
   (let ((completion-extra-properties
          (list :annotation-function
                (lambda (key)
                  (let ((desc (plist-get (cdr (assoc key hangul-input-layouts)) :description)))
                    (if desc (format "  -- %s" desc) ""))))))
     (list (completing-read "Layout: " (mapcar #'car hangul-input-layouts)))))
  (if (assoc name hangul-input-layouts)
      (progn
        (setq hangul-input-current-layout-name name)
        (message "Layout: %s" name))
    (error "Unknown layout: %s" name)))

(defun hangul-input--get-layout-info ()
  "Return resolved layout info plist for current layout."
  (let ((info (cdr (assoc hangul-input-current-layout-name hangul-input-layouts))))
    (when info
      (let ((km-sym (plist-get info :keymap))
            (ct-sym (plist-get info :combination-table)))
        (when (and km-sym ct-sym)
          (list :keymap (symbol-value km-sym)
                :type (plist-get info :type)
                :combination-table (symbol-value ct-sym)
                :description (plist-get info :description)))))))

;;; Toggle modes

(defun hangul-input-toggle-unpacked-mode ()
  "Toggle unpacked mode (Pul-eo-sseu-gi)."
  (interactive)
  (setq hangul-input-unpacked-mode (not hangul-input-unpacked-mode))
  (message "Hangul Unpacked Mode: %s" (if hangul-input-unpacked-mode "ON" "OFF")))

(defun hangul-input-toggle-nfd-mode ()
  "Toggle NFD mode (Cheot-Ga-Kkeut)."
  (interactive)
  (setq hangul-input-nfd-mode (not hangul-input-nfd-mode))
  (setq hangul-input-automata-nfd-mode hangul-input-nfd-mode)
  (message "Hangul NFD Mode: %s" (if hangul-input-nfd-mode "ON" "OFF")))

;;; Overlay management (composing character display)

(defun hangul-input--insert-composing (committed composing)
  "Replace overlay content with COMMITTED text and new COMPOSING text.
COMMITTED becomes permanent buffer text.  COMPOSING is shown under overlay."
  (let ((start (overlay-start quail-overlay))
        (end (overlay-end quail-overlay)))
    ;; Delete previous composing character
    (when (and start end (/= start end))
      (delete-region start end))
    ;; Insert committed text (permanent)
    (when (and committed (> (length committed) 0))
      (insert committed))
    ;; Insert new composing text (under overlay)
    (if (and composing (> (length composing) 0))
        (let ((comp-start (point)))
          (insert composing)
          (move-overlay quail-overlay comp-start (point)))
      (move-overlay quail-overlay (point) (point)))))

(defun hangul-input--composing-string ()
  "Return the current composing string from automata state."
  (when hangul-input--automata-state
    (hangul-input-automata-compose-syllable
     (nth 0 hangul-input--automata-state)
     (nth 1 hangul-input--automata-state)
     (nth 2 hangul-input--automata-state))))

;;; Sequential (2-set/3-set) input processing

(defun hangul-input--process-seq-key (key)
  "Process KEY in sequential (2-set/3-set) mode.
Returns nil to continue the input loop, or throws `hangul-input-exit'."
  (let* ((info (hangul-input--get-layout-info))
         (keymap (plist-get info :keymap))
         (table (plist-get info :combination-table))
         (type (plist-get info :type))
         (jamo (hangul-input-automata-map-key key keymap)))
    (if (and jamo (or (hangul-input-automata--is-cho jamo)
                      (hangul-input-automata--is-jung jamo)
                      (hangul-input-automata--is-jong jamo)))
        ;; Valid Jamo
        (let ((res (hangul-input-automata-step
                    hangul-input--automata-state jamo type table)))
          (hangul-input--insert-composing
           (cdr res)
           (when (car res)
             (hangul-input-automata-compose-syllable
              (nth 0 (car res)) (nth 1 (car res)) (nth 2 (car res)))))
          (setq hangul-input--automata-state (car res)))
      ;; Not a Jamo: commit and exit
      (hangul-input--insert-composing (hangul-input--composing-string) nil)
      (setq hangul-input--automata-state nil)
      (setq unread-command-events (list key))
      (throw 'hangul-input-exit nil))))

(defun hangul-input--process-seq-backspace ()
  "Handle backspace in sequential mode."
  (if hangul-input--automata-state
      (progn
        (setq hangul-input--automata-state nil)
        (hangul-input--insert-composing nil nil))
    ;; No composing state: pass backspace through
    (throw 'hangul-input-exit nil)))

;;; Moachigi (chording) input processing

(defun hangul-input--moachigi-composing-string ()
  "Return display string for current moachigi buffer."
  (when hangul-input--buffer
    (let* ((info (hangul-input--get-layout-info))
           (keymap (plist-get info :keymap))
           (keys (reverse hangul-input--buffer))
           (jamos (delq nil (mapcar (lambda (k) (hangul-input-automata-map-key k keymap)) keys))))
      (if jamos (apply #'string jamos) (apply #'string keys)))))

(defun hangul-input--commit-moachigi-chord ()
  "Commit the current moachigi chord buffer."
  (when hangul-input--buffer
    (let* ((info (hangul-input--get-layout-info))
           (keymap (plist-get info :keymap))
           (table (plist-get info :combination-table))
           (keys (reverse hangul-input--buffer))
           (results (hangul-input-automata-resolve-moachigi keys keymap table))
           (str (mapconcat (lambda (r) (if (stringp r) r (char-to-string r))) results "")))
      (setq hangul-input--buffer nil)
      (hangul-input--insert-composing str nil))))

(defun hangul-input--process-moachigi-key (key)
  "Process KEY in moachigi mode within the input loop."
  (push key hangul-input--buffer)
  (hangul-input--insert-composing nil (hangul-input--moachigi-composing-string))
  ;; Wait for more keys within chording delay
  (while (not (sit-for hangul-input-chording-delay))
    (let* ((seq (read-key-sequence nil))
           (next-key (and (> (length seq) 0) (aref seq 0))))
      (cond
       ;; More printable keys: accumulate
       ((and (numberp next-key) (> next-key 32) (< next-key 127))
        (push next-key hangul-input--buffer)
        (hangul-input--insert-composing nil (hangul-input--moachigi-composing-string)))
       ;; Backspace
       ((or (memq next-key '(127 8)) (eq next-key 'backspace))
        (when hangul-input--buffer
          (pop hangul-input--buffer))
        (if hangul-input--buffer
            (hangul-input--insert-composing nil (hangul-input--moachigi-composing-string))
          (hangul-input--insert-composing nil nil)
          (throw 'hangul-input-exit nil)))
       ;; Other key: commit chord and exit
       (t
        (hangul-input--commit-moachigi-chord)
        (setq unread-command-events (listify-key-sequence seq))
        (throw 'hangul-input-exit nil)))))
  ;; Timeout: commit chord
  (hangul-input--commit-moachigi-chord))

;;; Main input method function

(defun hangul-input--is-hangul-key-p (key info)
  "Return non-nil if KEY maps to a valid Jamo in current layout INFO."
  (and (numberp key) (> key 32) (< key 127)
       (let* ((keymap (plist-get info :keymap))
              (jamo (hangul-input-automata-map-key key keymap)))
         (and jamo (or (hangul-input-automata--is-cho jamo)
                       (hangul-input-automata--is-jung jamo)
                       (hangul-input-automata--is-jong jamo))))))

(defun hangul-input-translate (key)
  "Translate KEY through hangul input method.
This is set as `input-method-function' when the input method is active."
  (let ((info (hangul-input--get-layout-info)))
    (if (or buffer-read-only
            (null info)
            ;; In evil-mode, ONLY compose in insert/replace/emacs states
            ;; (and in minibuffer/isearch regardless of state)
            (and (bound-and-true-p evil-local-mode)
                 (not (minibufferp))
                 (not (bound-and-true-p isearch-mode))
                 (not (memq (bound-and-true-p evil-state) '(insert replace emacs))))
            (not (hangul-input--is-hangul-key-p key info)))
        ;; Non-hangul key: pass through immediately
        (list key)
      ;; Hangul key: enter composition loop
      (quail-setup-overlays nil)
      (let ((input-method-function nil)
            (echo-keystrokes 0)
            (help-char nil)
            (type (plist-get info :type)))
        (unwind-protect
            (catch 'hangul-input-exit
              (cond
               ;; Unpacked mode: just insert Jamo directly
               (hangul-input-unpacked-mode
                (let* ((keymap (plist-get info :keymap))
                       (jamo (hangul-input-automata-map-key key keymap)))
                  (when jamo (insert (char-to-string jamo)))))

               ;; Sequential (2-set/3-set)
               ((memq type '(2set 3set))
                (hangul-input--process-seq-key key)
                (while t
                  (let* ((seq (read-key-sequence nil))
                         (next-key (aref seq 0)))
                    (cond
                     ((hangul-input--is-hangul-key-p next-key info)
                      (hangul-input--process-seq-key next-key))
                     ((or (and (numberp next-key) (memq next-key '(127 8)))
                          (eq next-key 'backspace))
                      (hangul-input--process-seq-backspace))
                     (t
                      (hangul-input--insert-composing
                       (hangul-input--composing-string) nil)
                      (setq hangul-input--automata-state nil)
                      (setq unread-command-events
                            (listify-key-sequence seq))
                      (throw 'hangul-input-exit nil))))))

               ;; Moachigi (chording)
               ((eq type 'moachigi)
                (hangul-input--process-moachigi-key key))))
          (quail-delete-overlays)))
      nil)))

;;; Activation/Deactivation

(defun hangul-input--ensure-im (&rest _args)
  "Ensure input-method-function is set in current buffer.
Evil-mode resets input-method-function on state changes; this restores it.
Accepts &rest ARGS so it can be used as :after advice on evil-change-state."
  (when (and (bound-and-true-p default-input-method)
             (string= default-input-method "korean-hangul-input"))
    (unless (eq input-method-function #'hangul-input-translate)
      (setq-local input-method-function #'hangul-input-translate))
    (unless current-input-method
      (setq current-input-method "korean-hangul-input"))))

(defun hangul-input-method-activate (name &rest _args)
  "Activate hangul input method NAME."
  (setq deactivate-current-input-method-function #'hangul-input-method-deactivate)
  (setq describe-current-input-method-function #'hangul-input-method-help)
  (when (eq (selected-window) (minibuffer-window))
    (add-hook 'minibuffer-exit-hook 'quail-exit-from-minibuffer))
  (setq hangul-input--buffer nil
        hangul-input--automata-state nil
        hangul-input-automata-nfd-mode hangul-input-nfd-mode)
  (make-local-variable 'input-method-function)
  (setq input-method-function #'hangul-input-translate)
  (setq default-input-method "korean-hangul-input")
  ;; Evil compatibility: evil resets input-method-function on every state change.
  ;; input-method-function is checked at C level BEFORE pre-command-hook,
  ;; so we must advise evil's state change function directly.
  (when (bound-and-true-p evil-mode)
    (advice-add 'evil-change-state :after #'hangul-input--ensure-im))
)

(defun hangul-input--ensure-isearch-im ()
  "Ensure isearch uses our input method function.
isearch checks both isearch-input-method-function AND current-input-method."
  (when (and (bound-and-true-p default-input-method)
             (string= default-input-method "korean-hangul-input"))
    (setq isearch-input-method-function #'hangul-input-translate)
    (setq isearch-input-method-local-p t)
    (unless current-input-method
      (setq current-input-method "korean-hangul-input"))))

(defun hangul-input-method-deactivate ()
  "Deactivate the hangul input method."
  (kill-local-variable 'input-method-function)
  (advice-remove 'evil-change-state #'hangul-input--ensure-im)
  (remove-hook 'isearch-mode-hook #'hangul-input--ensure-isearch-im))

(defun hangul-input-method-help ()
  "Show help for the hangul input method."
  (with-output-to-temp-buffer "*Help*"
    (princ hangul-input--help-text)))

;;; Terminal emulator support (term, ansi-term, vterm, eat)
;; Terminal char-modes bypass input-method-function.
;; We intercept printable keys in each emulator's keymap, compose hangul,
;; then send composed characters to the subprocess.

(defvar hangul-input-term-mode nil
  "Non-nil when hangul input is active in a terminal emulator.")
(make-variable-buffer-local 'hangul-input-term-mode)

(defvar hangul-input--term-backend nil
  "Current terminal backend plist: (:keymap MAP :send-fn FN :raw-fn FN).")
(make-variable-buffer-local 'hangul-input--term-backend)

(defun hangul-input--detect-term-backend ()
  "Detect the current terminal emulator and return a backend plist."
  (cond
   ;; vterm
   ((and (derived-mode-p 'vterm-mode)
         (fboundp 'vterm-send-string)
         (boundp 'vterm-mode-map))
    (list :keymap vterm-mode-map
          :send-fn #'vterm-send-string
          :raw-fn (if (fboundp 'vterm--self-insert) #'vterm--self-insert #'vterm-send-return)
          :name "vterm"))
   ;; eat
   ((and (derived-mode-p 'eat-mode)
         (fboundp 'eat-self-input)
         (boundp 'eat-semi-char-mode-map))
    (list :keymap eat-semi-char-mode-map
          :send-fn (lambda (s) (eat-send-string-as-yank nil s))
          :raw-fn #'eat-self-input
          :name "eat"))
   ;; term / ansi-term (default)
   ((and (derived-mode-p 'term-mode)
         (fboundp 'term-send-raw-string)
         (boundp 'term-raw-map))
    (list :keymap term-raw-map
          :send-fn #'term-send-raw-string
          :raw-fn #'term-send-raw
          :name "term"))
   (t nil)))

(defun hangul-input-term-send (committed)
  "Send COMMITTED string to the terminal subprocess via current backend."
  (when (and committed (> (length committed) 0) hangul-input--term-backend)
    (funcall (plist-get hangul-input--term-backend :send-fn) committed)))

(defun hangul-input-term-send-raw ()
  "Send the current key as raw input via the backend."
  (when hangul-input--term-backend
    (funcall (plist-get hangul-input--term-backend :raw-fn))))

(defun hangul-input-term-process-key ()
  "Process a key in terminal char-mode through hangul input."
  (interactive)
  (let* ((key last-command-event)
         (info (hangul-input--get-layout-info)))
    (if (not (hangul-input--is-hangul-key-p key info))
        ;; Not a Jamo: commit composing, send raw
        (progn
          (when hangul-input--automata-state
            (hangul-input-term-send (hangul-input--composing-string))
            (setq hangul-input--automata-state nil)
            (message nil))
          (hangul-input-term-send-raw))
      ;; Jamo: process through automata
      (let* ((keymap (plist-get info :keymap))
             (table (plist-get info :combination-table))
             (type (plist-get info :type))
             (jamo (hangul-input-automata-map-key key keymap))
             (res (hangul-input-automata-step
                   hangul-input--automata-state jamo type table)))
        (when (cdr res)
          (hangul-input-term-send (cdr res)))
        (setq hangul-input--automata-state (car res))
        (if hangul-input--automata-state
            (message "한: %s" (or (hangul-input--composing-string) ""))
          (message nil))))))

(defun hangul-input-term-backspace ()
  "Handle backspace in terminal hangul input."
  (interactive)
  (if hangul-input--automata-state
      (progn
        (setq hangul-input--automata-state nil)
        (message "한:"))
    (hangul-input-term-send-raw)))

(defun hangul-input-term-commit-and-send ()
  "Commit current composing state and send the key raw."
  (interactive)
  (when hangul-input--automata-state
    (hangul-input-term-send (hangul-input--composing-string))
    (setq hangul-input--automata-state nil)
    (message nil))
  (hangul-input-term-send-raw))

(defun hangul-input-term-toggle ()
  "Toggle hangul input in terminal char-mode.
Works with term, ansi-term, vterm, and eat."
  (interactive)
  (if hangul-input-term-mode
      (hangul-input-term-deactivate)
    (hangul-input-term-activate)))

(defun hangul-input-term-activate ()
  "Activate hangul input in terminal char-mode."
  (let ((backend (hangul-input--detect-term-backend)))
    (unless backend
      (error "Not in a supported terminal emulator (term/vterm/eat)"))
    (setq hangul-input--term-backend backend)
    (setq hangul-input-term-mode t)
    (setq hangul-input--automata-state nil)
    (let ((keymap (plist-get backend :keymap)))
      ;; Bind printable keys
      (let ((i 33))
        (while (< i 127)
          (define-key keymap (char-to-string i) #'hangul-input-term-process-key)
          (setq i (1+ i))))
      ;; Bind special keys
      (define-key keymap (kbd "DEL") #'hangul-input-term-backspace)
      (define-key keymap (kbd "SPC") #'hangul-input-term-commit-and-send)
      (define-key keymap (kbd "RET") #'hangul-input-term-commit-and-send)
      (define-key keymap (kbd "C-\\") #'hangul-input-term-toggle))
    (message "Hangul input ON (%s, layout: %s)"
             (plist-get backend :name) hangul-input-current-layout-name)))

(defun hangul-input-term-deactivate ()
  "Deactivate hangul input in terminal char-mode."
  (when hangul-input--automata-state
    (hangul-input-term-send (hangul-input--composing-string))
    (setq hangul-input--automata-state nil))
  (when hangul-input--term-backend
    (let* ((backend hangul-input--term-backend)
           (keymap (plist-get backend :keymap))
           (raw-fn (plist-get backend :raw-fn)))
      ;; Restore all keys to raw
      (let ((i 33))
        (while (< i 127)
          (define-key keymap (char-to-string i) raw-fn)
          (setq i (1+ i))))
      (define-key keymap (kbd "DEL") raw-fn)
      (define-key keymap (kbd "SPC") raw-fn)
      (define-key keymap (kbd "RET") raw-fn)
      (define-key keymap (kbd "C-\\") raw-fn)))
  (setq hangul-input-term-mode nil)
  (setq hangul-input--term-backend nil)
  (message "Hangul input OFF"))

;;; Registration

(register-input-method
 "korean-hangul-input" "Korean" 'hangul-input-method-activate
 "한" "Hangul Input Method (2-Set, 3-Set, Ahnmatae)")

;; Global hooks (registered at load time, not activation time,
;; because evil may block activate-input-method).
;; These are no-ops when default-input-method is not our method.
(add-hook 'isearch-mode-hook #'hangul-input--ensure-isearch-im)
(with-eval-after-load 'evil
  (advice-add 'evil-change-state :after #'hangul-input--ensure-im))

(provide 'hangul-input)
;;; hangul-input.el ends here
