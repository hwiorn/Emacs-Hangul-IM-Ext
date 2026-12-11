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

(defvar isearch-input-method-local-p)

(defun hangul-input--ensure-im (&rest _args)
  "Ensure `input-method-function' stays set in Evil text-input states.
Evil resets `input-method-function' on state changes; restore it only
when `current-input-method' is \"korean-hangul-input\" and Evil is in an
input state (insert/replace/emacs), without overriding other input methods
such as Dvorak or Evil normal state."
  (when (and (equal current-input-method "korean-hangul-input")
             (memq (bound-and-true-p evil-state) '(insert replace emacs)))
    (unless (eq input-method-function #'hangul-input-translate)
      (setq-local input-method-function #'hangul-input-translate))))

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
