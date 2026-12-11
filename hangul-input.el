;;; hangul-input.el --- Hangul Input Method based on Online-HanGeul-IME -*- lexical-binding: t; -*-

;; Copyright (C) 2026  Tim Lee <hwiorn@gmail.com>

;; Author: Tim Lee <hwiorn@gmail.com>
;; Keywords: i18n, hangul, input method

;;; Commentary:

;; This package ports the Online-HanGeul-IME logic to Emacs.
;; It supports standard Hangul composition (2-set, 3-set) and Ahnmatae (chording) input.
;;
;; Uses `register-input-method' + `input-method-function' (like built-in hangul.el),
;; with a self-contained input loop that works in both GUI and terminal mode.
;;
;; Optional extensions:
;;   hangul-input-ext-evil  -- evil-mode integration
;;   hangul-input-ext-term  -- term/vterm/eat char-mode support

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
  "If non-nil, insert Jamos directly without composition (simplified Pul-eo-sseu-gi)."
  :type 'boolean
  :group 'hangul-input)

(defvar hangul-input-current-layout-name "2-KSX5002"
  "Current layout name.")

(defvar hangul-input--buffer nil
  "Buffer for currently pressed keys (for chording).")

(defvar hangul-input--automata-state nil
  "State for sequential automata (CHO JUNG JONG).")

(defvar-local hangul-input--gyeob-mo nil
  "Non-nil when current Jungseong came from a Shinsebeol right-hand vowel key.")

(defconst hangul-input--sin3-right-vowel-alist
  '((#x110F . #x1169)  ; ㅋ -> ㅗ
    (#x110E . #x116E)  ; ㅊ -> ㅜ
    (#x1106 . #x1173)  ; ㅁ -> ㅡ
    (#x1111 . #x119E)) ; ㅍ -> ㆍ
  "Right-hand Choseong-to-Jungseong mapping for Shinsebeol compound vowels.")

(defun hangul-input--sin3-layout-p ()
  "Return non-nil if the current layout is a Shinsebeol (Sin3) layout."
  (and (stringp hangul-input-current-layout-name)
       (string-prefix-p "Sin3-" hangul-input-current-layout-name)))

(defun hangul-input--resolve-jamo (key info)
  "Resolve KEY in layout INFO to a Jamo codepoint, applying Shinsebeol Galmadeuri."
  (let* ((keymap (plist-get info :keymap))
         (table (plist-get info :combination-table))
         (jamo (hangul-input-automata-map-key key keymap)))
    (if (not (and jamo (hangul-input--sin3-layout-p)))
        jamo
      (let ((cho (nth 0 hangul-input--automata-state))
            (jung (nth 1 hangul-input--automata-state))
            (jong (nth 2 hangul-input--automata-state)))
        (cond
         ;; Right-hand Galmadeuri: after Cho (no Jung yet), ㅋ/ㅊ/ㅁ/ㅍ -> ㅗ/ㅜ/ㅡ/ㆍ
         ((and cho (null jung) (null jong)
               (assq jamo hangul-input--sin3-right-vowel-alist))
          (setq hangul-input--gyeob-mo t)
          (cdr (assq jamo hangul-input--sin3-right-vowel-alist)))
         ;; Left-hand Galmadeuri: lowercase key whose lo=Jong and upcase=Jung
         ((and (>= key ?a) (<= key ?z)
               (hangul-input-automata--is-jong jamo))
          (let ((upper-jamo (hangul-input-automata-map-key (upcase key) keymap)))
            (cond
             ;; After Cho (no Jung yet): use Jung (no-shift vowel)
             ((and cho (null jung) (null jong)
                   upper-jamo (hangul-input-automata--is-jung upper-jamo))
              (setq hangul-input--gyeob-mo nil)
              upper-jamo)
             ;; After right-hand compound-vowel trigger: combine if valid compound vowel
             ((and hangul-input--gyeob-mo cho jung (null jong)
                   upper-jamo (hangul-input-automata--is-jung upper-jamo)
                   (hangul-input-automata-combine jung upper-jamo table))
              (setq hangul-input--gyeob-mo nil)
              upper-jamo)
             ;; Otherwise: normal Jongseong
             (t
              (setq hangul-input--gyeob-mo nil)
              jamo))))
         (t
          (setq hangul-input--gyeob-mo nil)
          jamo))))))

(defvar hangul-input--help-text
  "Hangul Input Method (2-Set, 3-Set, Ahnmatae).
Use C-\\ to toggle.  M-x hangul-input-set-layout to change layout.

Optional extensions:
  (require 'hangul-input-ext-evil)  ;; evil-mode integration
  (require 'hangul-input-ext-term)  ;; term/vterm char-mode support")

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
         (table (plist-get info :combination-table))
         (type (plist-get info :type))
         (jamo (hangul-input--resolve-jamo key info)))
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
      (setq hangul-input--automata-state nil
            hangul-input--gyeob-mo nil)
      (setq unread-command-events (list key))
      (throw 'hangul-input-exit nil))))

(defun hangul-input--process-seq-backspace ()
  "Handle backspace in sequential mode."
  (if hangul-input--automata-state
      (let ((new-state (hangul-input-automata-backspace hangul-input--automata-state)))
        (setq hangul-input--automata-state new-state)
        (hangul-input--insert-composing
         nil
         (when new-state
           (hangul-input-automata-compose-syllable
            (nth 0 new-state) (nth 1 new-state) (nth 2 new-state)))))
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

(defun hangul-input-method-activate (name &rest _args)
  "Activate hangul input method NAME."
  (setq deactivate-current-input-method-function #'hangul-input-method-deactivate)
  (setq describe-current-input-method-function #'hangul-input-method-help)
  (when (eq (selected-window) (minibuffer-window))
    (add-hook 'minibuffer-exit-hook 'quail-exit-from-minibuffer))
  (setq hangul-input--buffer nil
        hangul-input--automata-state nil)
  (make-local-variable 'input-method-function)
  (setq input-method-function #'hangul-input-translate)
  (setq default-input-method "korean-hangul-input"))

(defun hangul-input-method-deactivate ()
  "Deactivate the hangul input method."
  (kill-local-variable 'input-method-function))

(defun hangul-input-method-help ()
  "Show help for the hangul input method."
  (with-output-to-temp-buffer "*Help*"
    (princ hangul-input--help-text)))

;;; Registration

(register-input-method
 "korean-hangul-input" "Korean" 'hangul-input-method-activate
 "한" "Hangul Input Method (2-Set, 3-Set, Ahnmatae)")

(provide 'hangul-input)
;;; hangul-input.el ends here
