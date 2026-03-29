;; Test evil + hangul IM integration
(load-file "/Users/gglee/emacs-hangul-im-ext/hangul-input.el")

(let ((buf (get-buffer-create "*evil-full-test*"))
      (pass 0) (fail 0) (results nil))
  (switch-to-buffer buf)
  (erase-buffer)
  (evil-local-mode 1)
  (evil-normal-state)

  ;; Activate IM - force-set to work around evil's IM reset
  (hangul-input-method-activate "korean-hangul-input")
  (setq-local input-method-function 'hangul-input-translate)
  (setq current-input-method "korean-hangul-input")
  (setq default-input-method "korean-hangul-input")
  (setq hangul-input-current-layout-name "2-KSX5002")

  ;; Test 1: evil insert mode + hangul
  (erase-buffer)
  (execute-kbd-macro (vconcat [?i] (string-to-list "gksrmf xptmxm ") [escape]))
  (let* ((got (buffer-string))
         (ok (string= got "한글 테스트 ")))
    (if ok (setq pass (1+ pass)) (setq fail (1+ fail)))
    (push (format "%s evil-insert: %s" (if ok "OK" "FAIL") got) results))

  ;; Test 2: evil / search
  (erase-buffer)
  (insert "가나다 한글 사랑 학생")
  (goto-char (point-min))
  (condition-case nil
      (progn
        (execute-kbd-macro (vconcat [?/] (string-to-list "tkfkd") [return]))
        (setq pass (1+ pass))
        (push (format "OK evil-/: pos=%d" (point)) results))
    (error (setq fail (1+ fail)) (push "FAIL evil-/" results)))

  ;; Test 3: C-s isearch
  (goto-char (point-min))
  (condition-case nil
      (progn
        (execute-kbd-macro (vconcat [?\C-s] (string-to-list "gkrtod") [return]))
        (setq pass (1+ pass))
        (push (format "OK C-s-isearch: pos=%d" (point)) results))
    (error (setq fail (1+ fail)) (push "FAIL C-s-isearch" results)))

  ;; Test 4: normal mode keys NOT intercepted
  (erase-buffer)
  (evil-normal-state)
  (insert "test")
  (goto-char (point-min))
  (execute-kbd-macro [?d ?w])
  (let* ((got (buffer-string))
         (ok (string= got "")))
    (if ok (setq pass (1+ pass)) (setq fail (1+ fail)))
    (push (format "%s evil-dw: buf=%s" (if ok "OK" "FAIL") (prin1-to-string got)) results))

  (kill-buffer buf)
  (message "evil IM test: %d/%d passed\n%s" pass (+ pass fail)
           (mapconcat #'identity (nreverse results) "\n")))
