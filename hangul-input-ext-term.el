;;; hangul-input-ext-term.el --- Terminal emulator support for hangul-input -*- lexical-binding: t; -*-

;; Copyright (C) 2026  Tim Lee <hwiorn@gmail.com>

;; Author: Tim Lee <hwiorn@gmail.com>

;;; Commentary:

;; Terminal char-modes (term, ansi-term, vterm, vtermrs, eat) bypass
;; `input-method-function'.  This extension activates a buffer-local
;; minor mode (`hangul-input-term-mode') that intercepts printable keys,
;; composes Hangul via the automata, and sends committed characters to
;; the subprocess without mutating shared major-mode keymaps.
;;
;; Usage: press C-\ in any supported terminal char-mode to toggle.

;;; Code:

(require 'hangul-input)

(defvar term-raw-map)
(defvar vterm-mode-map)
(defvar vtermrs-mode-map)
(defvar eat-semi-char-mode-map)
(defvar hangul-input-term-mode)

(declare-function term-send-raw "term" ())
(declare-function term-send-raw-string "term" (chars))
(declare-function vterm-send-string "vterm" (string &optional paste-p))
(declare-function vterm--self-insert "vterm" ())
(declare-function vterm-send-backspace "vterm" ())
(declare-function vterm-send-space "vterm" ())
(declare-function vterm-send-return "vterm" ())
(declare-function vtermrs-send-string "vtermrs" (string))
(declare-function vtermrs--self-insert "vtermrs" ())
(declare-function vtermrs-send-backspace "vtermrs" ())
(declare-function vtermrs-send-space "vtermrs" ())
(declare-function vtermrs-send-return "vtermrs" ())
(declare-function eat-self-input "eat" (n &optional e))
(declare-function eat-send-string-as-yank "eat" (terminal string))
(declare-function evil-make-intercept-map "evil-core" (map &optional state local))
(declare-function evil-define-key* "evil-core" (state keymap key def &rest bindings))

(defvar hangul-input--term-backend nil
  "Current terminal backend plist: (:keymap MAP :send-fn FN :raw-fn FN :name STR).")
(make-variable-buffer-local 'hangul-input--term-backend)

(defvar-local hangul-input--term-overlay nil
  "Buffer-local overlay displaying Hangul preedit at terminal point.")

(defvar-local hangul-input--term-reanchor-pending nil
  "Non-nil when a deferred overlay re-anchor timer is already scheduled.")

(defun hangul-input-term--cursor-pos ()
  "Return the current terminal cursor position for preedit overlay placement."
  (if (derived-mode-p 'term-mode)
      (let ((proc (get-buffer-process (current-buffer))))
        (if (and proc (marker-position (process-mark proc)))
            (marker-position (process-mark proc))
          (point)))
    (point)))

(defun hangul-input-term--update-overlay (composing)
  "Show COMPOSING preedit overlay at terminal cursor without offset or jitter.
In fixed-grid terminals (`vtermrs-mode', `vterm-mode'), replaces 2 trailing
spaces in-place via `display' so line width never increases (zero horizontal
jitter).  In stream terminals, uses a `front-advance' `after-string' overlay
so async PTY echoes insert before the preedit."
  (if (and composing (> (length composing) 0))
      (let* ((pos (hangul-input-term--cursor-pos))
             (styled (propertize composing 'face 'hangul-input-composing-face))
             (width (string-width composing))
             (grid-p (derived-mode-p 'vtermrs-mode 'vterm-mode))
             (use-display (and grid-p
                               (> width 0)
                               (<= (+ pos width) (line-end-position))
                               (string= (buffer-substring-no-properties pos (+ pos width))
                                        (make-string width ?\s)))))
        (unless (overlayp hangul-input--term-overlay)
          (setq hangul-input--term-overlay (make-overlay pos pos nil t t))
          (overlay-put hangul-input--term-overlay 'priority 1000))
        (if use-display
            (progn
              (move-overlay hangul-input--term-overlay pos (+ pos width))
              (overlay-put hangul-input--term-overlay 'after-string nil)
              (overlay-put hangul-input--term-overlay 'display styled))
          (move-overlay hangul-input--term-overlay pos pos)
          (overlay-put hangul-input--term-overlay 'display nil)
          (overlay-put hangul-input--term-overlay 'after-string styled)))
    (when (overlayp hangul-input--term-overlay)
      (delete-overlay hangul-input--term-overlay)
      (setq hangul-input--term-overlay nil))))

(defun hangul-input-term--after-change (_beg _end _len)
  "Re-anchor composing overlay after async PTY echo updates the terminal buffer."
  (when (and hangul-input-term-mode
             hangul-input--automata-state
             (not hangul-input--term-reanchor-pending))
    (let ((buf (current-buffer)))
      (setq hangul-input--term-reanchor-pending t)
      (run-at-time 0 nil
                   (lambda ()
                     (when (buffer-live-p buf)
                       (with-current-buffer buf
                         (setq hangul-input--term-reanchor-pending nil)
                         (when (and hangul-input-term-mode hangul-input--automata-state)
                           (hangul-input-term--update-overlay
                            (hangul-input--composing-string))))))))))

(defvar hangul-input-term-mode-map
  (let ((map (make-sparse-keymap))
        (i 33))
    (while (< i 127)
      (define-key map (char-to-string i) #'hangul-input-term-process-key)
      (setq i (1+ i)))
    (define-key map (kbd "DEL") #'hangul-input-term-backspace)
    (define-key map [backspace] #'hangul-input-term-backspace)
    (define-key map (kbd "SPC") #'hangul-input-term-commit-and-send)
    (define-key map (kbd "RET") #'hangul-input-term-commit-and-send)
    (define-key map [return] #'hangul-input-term-commit-and-send)
    (define-key map (kbd "C-\\") #'hangul-input-term-toggle)
    (define-key map (kbd "S-SPC") #'hangul-input-term-toggle)
    map)
  "Keymap active when `hangul-input-term-mode' is enabled.")

(with-eval-after-load 'evil
  (when (fboundp 'evil-make-intercept-map)
    (evil-make-intercept-map hangul-input-term-mode-map 'insert)))

;;; Backend detection

(defun hangul-input--detect-term-backend ()
  "Detect the current terminal emulator and return a backend plist."
  (cond
   ;; vtermrs
   ((and (derived-mode-p 'vtermrs-mode)
         (fboundp 'vtermrs-send-string)
         (boundp 'vtermrs-mode-map))
    (list :keymap vtermrs-mode-map
          :send-fn #'vtermrs-send-string
          :raw-fn (if (fboundp 'vtermrs--self-insert) #'vtermrs--self-insert #'vtermrs-send-return)
          :del-fn (if (fboundp 'vtermrs-send-backspace) #'vtermrs-send-backspace #'vtermrs--self-insert)
          :spc-fn (if (fboundp 'vtermrs-send-space) #'vtermrs-send-space #'vtermrs--self-insert)
          :ret-fn (if (fboundp 'vtermrs-send-return) #'vtermrs-send-return #'vtermrs--self-insert)
          :name "vtermrs"))
   ;; vterm
   ((and (derived-mode-p 'vterm-mode)
         (fboundp 'vterm-send-string)
         (boundp 'vterm-mode-map))
    (list :keymap vterm-mode-map
          :send-fn #'vterm-send-string
          :raw-fn (if (fboundp 'vterm--self-insert) #'vterm--self-insert #'vterm-send-return)
          :del-fn (if (fboundp 'vterm-send-backspace) #'vterm-send-backspace (lambda () (vterm-send-string "\x7f")))
          :spc-fn (if (fboundp 'vterm-send-space) #'vterm-send-space (lambda () (vterm-send-string " ")))
          :ret-fn (if (fboundp 'vterm-send-return) #'vterm-send-return (lambda () (vterm-send-string "\r")))
          :name "vterm"))
   ;; eat (standalone, not eshell integration)
   ((and (derived-mode-p 'eat-mode)
         (fboundp 'eat-self-input)
         (boundp 'eat-semi-char-mode-map))
    (list :keymap eat-semi-char-mode-map
          :send-fn (lambda (s) (eat-send-string-as-yank nil s))
          :raw-fn #'eat-self-input
          :del-fn (lambda () (eat-send-string-as-yank nil "\x7f"))
          :spc-fn (lambda () (eat-send-string-as-yank nil " "))
          :ret-fn (lambda () (eat-send-string-as-yank nil "\r"))
          :name "eat"))
   ;; term / ansi-term
   ((and (derived-mode-p 'term-mode)
         (fboundp 'term-send-raw-string)
         (boundp 'term-raw-map))
    (list :keymap term-raw-map
          :send-fn #'term-send-raw-string
          :raw-fn #'term-send-raw
          :del-fn (lambda () (term-send-raw-string "\x7f"))
          :spc-fn (lambda () (term-send-raw-string " "))
          :ret-fn (lambda () (term-send-raw-string "\r"))
          :name "term"))
   (t nil)))

;;; Send functions

(defun hangul-input-term-send (committed)
  "Send COMMITTED string to the terminal subprocess via current backend."
  (when (and committed (> (length committed) 0) hangul-input--term-backend)
    (funcall (plist-get hangul-input--term-backend :send-fn) committed)))

(defun hangul-input-term-send-raw (&optional key-prop)
  "Send the current key as raw input via the backend.
When KEY-PROP is non-nil (e.g., `:del-fn', `:spc-fn', `:ret-fn'),
prefer that backend function."
  (when hangul-input--term-backend
    (funcall (or (and key-prop (plist-get hangul-input--term-backend key-prop))
                 (plist-get hangul-input--term-backend :raw-fn)))))

;;; Key processing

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
            (setq hangul-input--automata-state nil
                  hangul-input--gyeob-mo nil)
            (hangul-input-term--update-overlay nil)
            (message nil))
          (hangul-input-term-send-raw))
      ;; Jamo: process through automata (including Shinsebeol Galmadeuri)
      (let* ((table (plist-get info :combination-table))
             (type (plist-get info :type))
             (jamo (hangul-input--resolve-jamo key info))
             (res (hangul-input-automata-step
                   hangul-input--automata-state jamo type table)))
        (when (cdr res)
          (hangul-input-term-send (cdr res)))
        (setq hangul-input--automata-state (car res))
        (let ((comp (hangul-input--composing-string)))
          (hangul-input-term--update-overlay comp)
          (if comp
              (message "한: %s" comp)
            (message nil)))))))

(defun hangul-input-term-backspace ()
  "Handle backspace in terminal hangul input."
  (interactive)
  (if hangul-input--automata-state
      (let ((new-state (hangul-input-automata-backspace hangul-input--automata-state)))
        (setq hangul-input--automata-state new-state)
        (let ((comp (when new-state
                      (hangul-input-automata-compose-syllable
                       (nth 0 new-state) (nth 1 new-state) (nth 2 new-state)))))
          (hangul-input-term--update-overlay comp)
          (if comp
              (message "한: %s" comp)
            (message nil))))
    (hangul-input-term-send-raw :del-fn)))

(defun hangul-input-term-commit-and-send ()
  "Commit current composing state and send the key raw."
  (interactive)
  (when hangul-input--automata-state
    (hangul-input-term-send (hangul-input--composing-string))
    (setq hangul-input--automata-state nil
          hangul-input--gyeob-mo nil)
    (hangul-input-term--update-overlay nil)
    (message nil))
  (cond
   ((eq last-command-event ?\s) (hangul-input-term-send-raw :spc-fn))
   ((memq last-command-event '(return ?\r ?\n)) (hangul-input-term-send-raw :ret-fn))
   (t (hangul-input-term-send-raw))))

;;; Minor mode / Toggle / Activate / Deactivate

(define-minor-mode hangul-input-term-mode
  "Buffer-local minor mode for Hangul input in terminal emulators."
  :init-value nil
  :lighter " 한"
  :keymap hangul-input-term-mode-map
  (if hangul-input-term-mode
      (let ((backend (hangul-input--detect-term-backend)))
        (unless backend
          (setq hangul-input-term-mode nil)
          (error "Not in a supported terminal emulator (term/vterm/vtermrs/eat)"))
        (setq hangul-input--term-backend backend)
        (setq hangul-input--automata-state nil)
        (add-hook 'after-change-functions #'hangul-input-term--after-change nil t)
        (message "Hangul input ON (%s, layout: %s)"
                 (plist-get backend :name) hangul-input-current-layout-name))
    (remove-hook 'after-change-functions #'hangul-input-term--after-change t)
    (when hangul-input--automata-state
      (hangul-input-term-send (hangul-input--composing-string))
      (setq hangul-input--automata-state nil
            hangul-input--gyeob-mo nil))
    (hangul-input-term--update-overlay nil)
    (setq hangul-input--term-backend nil)
    (message "Hangul input OFF")))

(defun hangul-input-term-toggle ()
  "Toggle hangul input in terminal char-mode.
Works with term, ansi-term, vterm, vtermrs, and eat."
  (interactive)
  (hangul-input-term-mode (if hangul-input-term-mode -1 1)))

(defun hangul-input-term-activate ()
  "Activate hangul input in terminal char-mode."
  (interactive)
  (hangul-input-term-mode 1))

(defun hangul-input-term-deactivate ()
  "Deactivate hangul input in terminal char-mode."
  (interactive)
  (hangul-input-term-mode -1))

;;; Auto-bind C-\ and S-SPC in supported terminal keymaps
(defun hangul-input--bind-term-toggle (map)
  "Bind `C-\\' and `S-SPC' to `hangul-input-term-toggle' in MAP."
  (define-key map (kbd "C-\\") #'hangul-input-term-toggle)
  (define-key map (kbd "S-SPC") #'hangul-input-term-toggle)
  (with-eval-after-load 'evil
    (when (fboundp 'evil-define-key*)
      (evil-define-key* 'insert map (kbd "C-\\") #'hangul-input-term-toggle)
      (evil-define-key* 'insert map (kbd "S-SPC") #'hangul-input-term-toggle))))

(with-eval-after-load 'term
  (hangul-input--bind-term-toggle term-raw-map))
(with-eval-after-load 'vterm
  (when (boundp 'vterm-mode-map)
    (hangul-input--bind-term-toggle vterm-mode-map)))
(with-eval-after-load 'vtermrs
  (when (boundp 'vtermrs-mode-map)
    (hangul-input--bind-term-toggle vtermrs-mode-map)))
(with-eval-after-load 'eat
  (when (boundp 'eat-semi-char-mode-map)
    (hangul-input--bind-term-toggle eat-semi-char-mode-map)))

(provide 'hangul-input-ext-term)
;;; hangul-input-ext-term.el ends here
