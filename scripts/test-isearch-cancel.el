;; Test isearch cancellation scenarios
(load-file "/Users/gglee/emacs-hangul-im-ext/hangul-input.el")

(let ((buf (get-buffer-create "*isq*"))
      (pass 0) (fail 0) (results nil))
  (switch-to-buffer buf)
  (activate-input-method "korean-hangul-input")
  (setq hangul-input-current-layout-name "2-KSX5002")

  ;; T1: C-s find 한글, RET accept — buffer unchanged
  (erase-buffer) (insert "가나다 한글 사랑") (goto-char (point-min))
  (condition-case nil
      (execute-kbd-macro (vconcat [?\C-s] (string-to-list "gksrmf") [return]))
    (quit nil) (error nil))
  (let ((ok (string= (buffer-string) "가나다 한글 사랑")))
    (if ok (setq pass (1+ pass)) (setq fail (1+ fail)))
    (push (format "%s T1-find-accept: buf-intact, pos=%d" (if ok "OK" "FAIL") (point)) results))

  ;; T2: C-s, ESC exit — buffer unchanged, returns to start
  (goto-char (point-min))
  (let ((start (point)))
    (condition-case nil
        (execute-kbd-macro (vconcat [?\C-s] (string-to-list "tkf") [escape]))
      (quit nil) (error nil))
    (let ((ok (string= (buffer-string) "가나다 한글 사랑")))
      (if ok (setq pass (1+ pass)) (setq fail (1+ fail)))
      (push (format "%s T2-esc-partial: buf-intact" (if ok "OK" "FAIL")) results)))

  ;; T3: After isearch cancel, hangul insert works normally
  (goto-char (point-max))
  (condition-case nil
      (execute-kbd-macro (vconcat (string-to-list " gksrmf ")))
    (quit nil) (error nil))
  (let ((ok (string-match-p "한글" (buffer-string))))
    (if ok (setq pass (1+ pass)) (setq fail (1+ fail)))
    (push (format "%s T3-after-cancel-insert: %s" (if ok "OK" "FAIL") (buffer-string)) results))

  (kill-buffer buf)
  (message "isearch cancel: %d/%d passed\n%s" pass (+ pass fail)
           (mapconcat #'identity (nreverse results) "\n")))
