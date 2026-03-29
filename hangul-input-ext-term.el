;;; hangul-input-ext-term.el --- Terminal emulator support for hangul-input -*- lexical-binding: t; -*-

;; Copyright (C) 2026  Tim Lee <hwiorn@gmail.com>

;; Author: Tim Lee <hwiorn@gmail.com>

;;; Commentary:

;; Terminal char-modes (term, ansi-term, vterm, eat) bypass
;; `input-method-function'.  This extension intercepts printable keys
;; in each emulator's keymap, composes hangul via the automata, then
;; sends composed characters to the subprocess.
;;
;; Usage: press C-\ in any supported terminal char-mode to toggle.

;;; Code:

(require 'hangul-input)

(defvar hangul-input-term-mode nil
  "Non-nil when hangul input is active in a terminal emulator.")
(make-variable-buffer-local 'hangul-input-term-mode)

(defvar hangul-input--term-backend nil
  "Current terminal backend plist: (:keymap MAP :send-fn FN :raw-fn FN :name STR).")
(make-variable-buffer-local 'hangul-input--term-backend)

;;; Backend detection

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
   ;; eat (standalone, not eshell integration)
   ((and (derived-mode-p 'eat-mode)
         (fboundp 'eat-self-input)
         (boundp 'eat-semi-char-mode-map))
    (list :keymap eat-semi-char-mode-map
          :send-fn (lambda (s) (eat-send-string-as-yank nil s))
          :raw-fn #'eat-self-input
          :name "eat"))
   ;; term / ansi-term
   ((and (derived-mode-p 'term-mode)
         (fboundp 'term-send-raw-string)
         (boundp 'term-raw-map))
    (list :keymap term-raw-map
          :send-fn #'term-send-raw-string
          :raw-fn #'term-send-raw
          :name "term"))
   (t nil)))

;;; Send functions

(defun hangul-input-term-send (committed)
  "Send COMMITTED string to the terminal subprocess via current backend."
  (when (and committed (> (length committed) 0) hangul-input--term-backend)
    (funcall (plist-get hangul-input--term-backend :send-fn) committed)))

(defun hangul-input-term-send-raw ()
  "Send the current key as raw input via the backend."
  (when hangul-input--term-backend
    (funcall (plist-get hangul-input--term-backend :raw-fn))))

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
      (let ((new-state (hangul-input-automata-backspace hangul-input--automata-state)))
        (setq hangul-input--automata-state new-state)
        (if new-state
            (message "한: %s" (hangul-input-automata-compose-syllable
                               (nth 0 new-state) (nth 1 new-state) (nth 2 new-state)))
          (message nil)))
    (hangul-input-term-send-raw)))

(defun hangul-input-term-commit-and-send ()
  "Commit current composing state and send the key raw."
  (interactive)
  (when hangul-input--automata-state
    (hangul-input-term-send (hangul-input--composing-string))
    (setq hangul-input--automata-state nil)
    (message nil))
  (hangul-input-term-send-raw))

;;; Toggle / Activate / Deactivate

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

;;; Auto-bind C-\ in term-raw-map
(with-eval-after-load 'term
  (define-key term-raw-map (kbd "C-\\") #'hangul-input-term-toggle))

(provide 'hangul-input-ext-term)
;;; hangul-input-ext-term.el ends here
