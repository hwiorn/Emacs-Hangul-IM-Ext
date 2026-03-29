;;; hangul-input-ext-evil.el --- Evil-mode integration for hangul-input -*- lexical-binding: t; -*-

;; Copyright (C) 2026  Tim Lee <hwiorn@gmail.com>

;; Author: Tim Lee <hwiorn@gmail.com>

;;; Commentary:

;; Evil-mode resets `input-method-function' on every state change.
;; This extension restores it so hangul input works in:
;; - evil insert/replace/emacs states
;; - evil / and ? search (minibuffer)
;; - C-s isearch within evil

;;; Code:

(require 'hangul-input)

(defun hangul-input--ensure-im (&rest _args)
  "Ensure input-method-function is set in current buffer.
Evil resets input-method-function on state changes; this restores it.
Accepts &rest ARGS so it can be used as :after advice."
  (when (and (bound-and-true-p default-input-method)
             (string= default-input-method "korean-hangul-input"))
    (unless (eq input-method-function #'hangul-input-translate)
      (setq-local input-method-function #'hangul-input-translate))
    (unless current-input-method
      (setq current-input-method "korean-hangul-input"))))

(defun hangul-input--ensure-isearch-im ()
  "Ensure isearch uses our input method function.
isearch checks both `isearch-input-method-function' and `current-input-method'."
  (when (and (bound-and-true-p default-input-method)
             (string= default-input-method "korean-hangul-input"))
    (setq isearch-input-method-function #'hangul-input-translate)
    (setq isearch-input-method-local-p t)
    (unless current-input-method
      (setq current-input-method "korean-hangul-input"))))

;; Advise evil-change-state to restore input-method-function
(with-eval-after-load 'evil
  (advice-add 'evil-change-state :after #'hangul-input--ensure-im))

;; isearch hook to fix isearch-input-method-function
(add-hook 'isearch-mode-hook #'hangul-input--ensure-isearch-im)

(provide 'hangul-input-ext-evil)
;;; hangul-input-ext-evil.el ends here
