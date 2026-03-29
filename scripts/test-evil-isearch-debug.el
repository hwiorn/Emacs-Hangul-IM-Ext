;; Deep debug of C-s isearch + evil + hangul IM
(load-file "/Users/gglee/emacs-hangul-im-ext/hangul-input.el")

(switch-to-buffer (get-buffer-create "*isearch-deep*"))
(erase-buffer)
(evil-local-mode 1)
(evil-normal-state)
(activate-input-method "korean-hangul-input")
(setq hangul-input-current-layout-name "2-KSX5002")

;; Check state right now
(message "BEFORE isearch: imf=%s cim=%s evil=%s"
         input-method-function current-input-method evil-state)

;; Hook into isearch-mode-hook to check state at isearch start
(defvar hangul--isearch-start-state nil)
(add-hook 'isearch-mode-hook
  (lambda ()
    (setq hangul--isearch-start-state
          (format "isearch-start: imf=%s isearch-imf=%s cim=%s"
                  input-method-function
                  isearch-input-method-function
                  current-input-method))))

;; Run C-s with just one char then C-g
(condition-case nil
    (execute-kbd-macro (vconcat [?\C-s] [?g] [?\C-g]))
  (error nil))

(message "ISEARCH STATE: %s" hangul--isearch-start-state)
(kill-buffer "*isearch-deep*")
