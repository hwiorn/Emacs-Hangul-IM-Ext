;;; hangul-input.el --- Hangul Input Method based on Online-HanGeul-IME -*- lexical-binding: t; -*-

;; Copyright (C) 2026  OpenCode

;; Author: Sisyphus
;; Keywords: i18n, hangul, input method

;;; Commentary:

;; This package ports the Online-HanGeul-IME logic to Emacs.
;; It supports standard Hangul composition (2-set, 3-set) and Ahnmatae (chording) input.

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

(defvar hangul-input-current-layout-name "3m-Anmatae"
  "Current layout name.")

(defvar hangul-input--buffer nil
  "Buffer for currently pressed keys (for chording).")

(defvar hangul-input--timer nil
  "Timer for chording commit.")

(defvar hangul-input--automata-state nil
  "State for sequential automata (CHO JUNG JONG).")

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
      (setq hangul-input-current-layout-name name)
    (error "Unknown layout: %s" name)))

(defun hangul-input--get-layout-info ()
  "Return resolved layout info plist for current layout.
Symbols for :keymap and :combination-table are resolved to their values."
  (let ((info (cdr (assoc hangul-input-current-layout-name hangul-input-layouts))))
    (when info
      (let ((km-sym (plist-get info :keymap))
            (ct-sym (plist-get info :combination-table)))
        (when (and km-sym ct-sym)
          (list :keymap (symbol-value km-sym)
                :type (plist-get info :type)
                :combination-table (symbol-value ct-sym)
                :description (plist-get info :description)))))))

(defun hangul-input--update-overlay ()
  "Update the Quail overlay."
  (when (and (boundp 'quail-overlay) quail-overlay (overlayp quail-overlay))
    (let ((info (hangul-input--get-layout-info)))
      (cond
       ((eq (plist-get info :type) 'moachigi)
        (if hangul-input--buffer
            (let* ((keys (reverse hangul-input--buffer))
                   (keymap (plist-get info :keymap))
                   (jamos (mapcar (lambda (k) (hangul-input-automata-map-key k keymap)) keys))
                   (display-str (apply #'string (delq nil jamos))))
              (quail-show-guidance)
              (quail-delete-overlays)
              (when (fboundp 'quail-show-current-str) (quail-show-current-str))
              (move-overlay quail-overlay (point) (point))
              (overlay-put quail-overlay 'before-string
                           (propertize (if (string= display-str "") (apply #'string keys) display-str)
                                       'face 'underline)))
          (quail-delete-overlays)))

       ((or (eq (plist-get info :type) '2set) (eq (plist-get info :type) '3set))
        (if hangul-input--automata-state
            (let ((cho (nth 0 hangul-input--automata-state))
                  (jung (nth 1 hangul-input--automata-state))
                  (jong (nth 2 hangul-input--automata-state)))
              (quail-show-guidance)
              (quail-delete-overlays)
              (when (fboundp 'quail-show-current-str) (quail-show-current-str))
              (move-overlay quail-overlay (point) (point))
              (overlay-put quail-overlay 'before-string
                           (propertize (hangul-input-automata-compose-syllable cho jung jong)
                                       'face 'underline)))
          (quail-delete-overlays)))))))

(defun hangul-input--commit-moachigi ()
  "Commit the current moachigi buffer."
  (when hangul-input--buffer
    (let* ((keys (reverse hangul-input--buffer))
           (info (hangul-input--get-layout-info))
           (keymap (plist-get info :keymap))
           (table (plist-get info :combination-table)))
      (setq hangul-input--buffer nil)
      (hangul-input--update-overlay)
      (let ((results (hangul-input-automata-resolve-moachigi keys keymap table)))
        (dolist (char results)
          (insert char)))))
  (setq hangul-input--timer nil))

(defun hangul-input--commit-automata ()
  "Commit the current automata state."
  (when hangul-input--automata-state
    (let ((cho (nth 0 hangul-input--automata-state))
          (jung (nth 1 hangul-input--automata-state))
          (jong (nth 2 hangul-input--automata-state)))
      (insert (hangul-input-automata-compose-syllable cho jung jong))
      (setq hangul-input--automata-state nil)
      (hangul-input--update-overlay))))

(defun hangul-input-method (key)
  "Input method function."
  (if (or buffer-read-only (not (numberp key)))
      (list key)
    (let* ((info (hangul-input--get-layout-info))
           (type (plist-get info :type)))
      
      ;; Unpacked Mode (Pul-eo-sseu-gi)
      (if hangul-input-unpacked-mode
          (let* ((keymap (plist-get info :keymap))
                 (jamo (hangul-input-automata-map-key key keymap)))
            (if jamo
                (progn (insert jamo) nil)
              (list key)))
        
        ;; Normal Modes
        (cond
         ;; Moachigi Logic
         ((eq type 'moachigi)
          (cond
           ((memq key '(127 8)) ; Backspace
            (if hangul-input--buffer
                (progn
                  (pop hangul-input--buffer)
                  (if hangul-input--timer (cancel-timer hangul-input--timer))
                  (if hangul-input--buffer
                      (setq hangul-input--timer (run-at-time hangul-input-chording-delay nil #'hangul-input--commit-moachigi))
                    (setq hangul-input--timer nil))
                  (hangul-input--update-overlay)
                  nil)
              (list key)))
           ((and (> key 32) (< key 127))
            (push key hangul-input--buffer)
            (if hangul-input--timer (cancel-timer hangul-input--timer))
            (setq hangul-input--timer (run-at-time hangul-input-chording-delay nil #'hangul-input--commit-moachigi))
            (hangul-input--update-overlay)
            nil)
           (t
            (when hangul-input--buffer (hangul-input--commit-moachigi))
            (list key))))

         ;; Sequential Logic
         ((or (eq type '2set) (eq type '3set))
          (cond
           ((memq key '(127 8)) ; Backspace
            (if hangul-input--automata-state
                (progn
                  ;; Simplified backspace: just clear state (or implement undo)
                  (setq hangul-input--automata-state nil)
                  (hangul-input--update-overlay)
                  nil)
              (list key)))
           ((and (> key 32) (< key 127))
            (let* ((keymap (plist-get info :keymap))
                   (table (plist-get info :combination-table))
                   (jamo (hangul-input-automata-map-key key keymap)))
              (if (and jamo (or (hangul-input-automata--is-cho jamo)
                                (hangul-input-automata--is-jung jamo)
                                (hangul-input-automata--is-jong jamo)))
                  (let ((res (hangul-input-automata-step hangul-input--automata-state jamo type table)))
                    (when (cdr res) (insert (cdr res)))
                    (setq hangul-input--automata-state (car res))
                    (hangul-input--update-overlay)
                    nil)
                (progn
                  (hangul-input--commit-automata)
                  (list key)))))
           (t
            (hangul-input--commit-automata)
            (list key)))))))))

(defun hangul-input-activate (name)
  "Activate the hangul-input method."
  (setq hangul-input--buffer nil)
  (setq hangul-input--automata-state nil)
  (setq hangul-input-automata-nfd-mode hangul-input-nfd-mode)
  (when (timerp hangul-input--timer)
    (cancel-timer hangul-input--timer))
  (setq hangul-input--timer nil))

(defun hangul-input-deactivate ()
  "Deactivate the hangul-input method."
  (when hangul-input--buffer (hangul-input--commit-moachigi))
  (when hangul-input--automata-state (hangul-input--commit-automata))
  (when (timerp hangul-input--timer)
    (cancel-timer hangul-input--timer)))

;;; Quail Registration

(quail-define-package
 "korean-hangul-input" "Korean" "한" t
 "Hangul Input Method (Ahnmatae, 2-Set, 3-Set)."
 nil t t t t nil nil #'hangul-input-activate #'hangul-input-method)

(provide 'hangul-input)
;;; hangul-input.el ends here
