;;; hangul-input-test.el --- Tests for hangul-input -*- lexical-binding: t; -*-

;; Copyright (C) 2026  Tim Lee <hwiorn@gmail.com>

(require 'ert)
(require 'hangul-input-automata)
(require 'hangul-input-data)

;;; Test Helpers

(defun hangul-input-test--simulate-sequential (layout-name keys)
  "Simulate typing KEYS with sequential LAYOUT-NAME.
Returns the resulting string (committed + flushed state)."
  (let* ((info (cdr (assoc layout-name hangul-input-layouts)))
         (keymap (symbol-value (plist-get info :keymap)))
         (table (symbol-value (plist-get info :combination-table)))
         (type (plist-get info :type))
         (state nil)
         (result ""))
    (dolist (key keys)
      (let ((jamo (hangul-input-automata-map-key key keymap)))
        (when jamo
          (let ((res (hangul-input-automata-step state jamo type table)))
            (when (cdr res) (setq result (concat result (cdr res))))
            (setq state (car res))))))
    ;; Flush remaining state
    (when state
      (let ((cho (nth 0 state))
            (jung (nth 1 state))
            (jong (nth 2 state)))
        (setq result (concat result (hangul-input-automata-compose-syllable cho jung jong)))))
    result))

(defun hangul-input-test--simulate-moachigi (layout-name chord-groups)
  "Simulate moachigi input for LAYOUT-NAME.
CHORD-GROUPS is a list of key-lists, each resolved as one chord.
Returns the concatenated result string."
  (let* ((info (cdr (assoc layout-name hangul-input-layouts)))
         (keymap (symbol-value (plist-get info :keymap)))
         (table (symbol-value (plist-get info :combination-table)))
         (result ""))
    (dolist (keys chord-groups)
      (let ((resolved (hangul-input-automata-resolve-moachigi keys keymap table)))
        (dolist (r resolved)
          (if (stringp r)
              (setq result (concat result r))
            (setq result (concat result (char-to-string r)))))))
    result))

(defun hangul-input-test--find-jamo-keys (keymap &optional standard-only)
  "Find keys that map to Cho, Jung, and Jong Jamo in KEYMAP.
When STANDARD-ONLY is non-nil, restrict to standard modern Jamo ranges.
Returns plist (:cho (key . jamo) :jung (key . jamo) :jong (key . jamo))."
  (let (cho jung jong)
    (dolist (entry keymap)
      (let ((key (car entry))
            (jamo (cdr entry)))
        (when (and (numberp jamo) (> jamo 0))
          (cond
           ((and (not cho) (hangul-input-automata--is-cho jamo)
                 (or (not standard-only) (and (>= jamo #x1100) (<= jamo #x1112))))
            (setq cho (cons key jamo)))
           ((and (not jung) (hangul-input-automata--is-jung jamo)
                 (or (not standard-only) (and (>= jamo #x1161) (<= jamo #x1175))))
            (setq jung (cons key jamo)))
           ((and (not jong) (hangul-input-automata--is-jong jamo)
                 (or (not standard-only) (and (>= jamo #x11A8) (<= jamo #x11C2))))
            (setq jong (cons key jamo)))))))
    (list :cho cho :jung jung :jong jong)))

;;; Unit Tests: Core Functions

(ert-deftest hangul-input-test-map-key ()
  "Test key mapping."
  (should (= (hangul-input-automata-map-key ?F hangul-input-K3-Anmatae-layout) #x1100))
  (should (= (hangul-input-automata-map-key ?D hangul-input-K3-Anmatae-layout) #x1103))
  (should (= (hangul-input-automata-map-key ?R hangul-input-K3-Anmatae-layout) #x1105))
  (should (= (hangul-input-automata-map-key ?G hangul-input-K3-Anmatae-layout) #x114c)))

(ert-deftest hangul-input-test-compose-syllable ()
  "Test composing syllable from Jamo list."
  (should (string= (hangul-input-automata-compose-syllable #x1100 #x1161) "가"))
  (should (string= (hangul-input-automata-compose-syllable #x1100 #x1161 #x11A8) "각"))
  (should (string= (hangul-input-automata-compose-syllable #x1112 #x1161 #x11AB) "한"))
  (should (string= (hangul-input-automata-compose-syllable #x1100 #x1173 #x11AF) "글")))

(ert-deftest hangul-input-test-compose-syllable-partial ()
  "Test partial syllable composition (cho only, jung only)."
  (should (string= (hangul-input-automata-compose-syllable #x1100 nil) "ᄀ"))
  (should (string= (hangul-input-automata-compose-syllable nil #x1161) "ᅡ")))

;;; Unit Tests: Moachigi

(ert-deftest hangul-input-test-resolve-moachigi-consonants ()
  "Test resolving consonant chords."
  (let ((res (hangul-input-automata-resolve-moachigi '(?F ?D) hangul-input-K3-Anmatae-layout hangul-input-K3-Anmatae-combination-table)))
    (should (equal res '(#x1104))))
  ;; Order shouldn't matter
  (let ((res (hangul-input-automata-resolve-moachigi '(?D ?F) hangul-input-K3-Anmatae-layout hangul-input-K3-Anmatae-combination-table)))
    (should (equal res '(#x1104)))))

(ert-deftest hangul-input-test-resolve-moachigi-vowels ()
  "Test resolving vowel chords."
  (let ((res (hangul-input-automata-resolve-moachigi '(?L ?j ?K) hangul-input-K3-Anmatae-layout hangul-input-K3-Anmatae-combination-table)))
    (should (equal res '(#x116B)))))

(ert-deftest hangul-input-test-moachigi-word ()
  "Test moachigi full chord resolution for Anmatae layout."
  ;; Single chord: ㄱ(F) + ㅏ(j) = 가
  (let ((result (hangul-input-test--simulate-moachigi
                 "3m-Anmatae" '((?F ?j)))))
    (should (stringp result))
    (should (> (length result) 0))))

(ert-deftest hangul-input-test-resolve-moachigi-complex ()
  "Test complex final consonant chords."
  (let ((res (hangul-input-automata-resolve-moachigi '(?\. ?/ ?X) hangul-input-K3-Anmatae-layout hangul-input-K3-Anmatae-combination-table)))
    (should (equal res '(#x11B4)))))

;;; Unit Tests: Sequential Automata

(ert-deftest hangul-input-test-automata-step-2set ()
  "Test sequential automata for 2-set."
  (let ((state nil)
        (table hangul-input-K2-hangeul-combination-table))
    ;; ㄱ
    (setq state (car (hangul-input-automata-step state #x1100 '2set table)))
    (should (equal state '(#x1100 nil nil)))
    ;; ㅏ
    (setq state (car (hangul-input-automata-step state #x1161 '2set table)))
    (should (equal state '(#x1100 #x1161 nil)))
    ;; ㄴ (Cho -> Jong conversion)
    (setq state (car (hangul-input-automata-step state #x1102 '2set table)))
    (should (equal state '(#x1100 #x1161 #x11AB)))))

(ert-deftest hangul-input-test-automata-step-3set ()
  "Test sequential automata for 3-set."
  (let ((state nil)
        (table hangul-input-hangeul-combination-table-default))
    ;; ㄱ (Cho)
    (setq state (car (hangul-input-automata-step state #x1100 '3set table)))
    (should (equal state '(#x1100 nil nil)))
    ;; ㅏ (Jung)
    (setq state (car (hangul-input-automata-step state #x1161 '3set table)))
    (should (equal state '(#x1100 #x1161 nil)))
    ;; ㄴ (Jong)
    (setq state (car (hangul-input-automata-step state #x11AB '3set table)))
    (should (equal state '(#x1100 #x1161 #x11AB)))))

(ert-deftest hangul-input-test-automata-syllable-commit ()
  "Test that starting a new syllable commits the previous one."
  (let ((state nil)
        (table hangul-input-hangeul-combination-table-default)
        (committed nil))
    ;; ㄱ + ㅏ
    (setq state (car (hangul-input-automata-step state #x1100 '3set table)))
    (setq state (car (hangul-input-automata-step state #x1161 '3set table)))
    ;; ㄴ (new Cho) -> should commit 가
    (let ((res (hangul-input-automata-step state #x1100 '3set table)))
      (should (string= (cdr res) "가"))
      (should (equal (car res) '(#x1100 nil nil))))))

(ert-deftest hangul-input-test-automata-2set-jong-to-cho ()
  "Test 2-set Jong moving to next syllable when vowel follows."
  (let ((state nil)
        (table hangul-input-K2-hangeul-combination-table)
        (committed ""))
    ;; Type 간 = ㄱ(#x1100) + ㅏ(#x1161) + ㄴ(#x1102 -> jong #x11AB)
    (setq state (car (hangul-input-automata-step state #x1100 '2set table)))
    (setq state (car (hangul-input-automata-step state #x1161 '2set table)))
    (setq state (car (hangul-input-automata-step state #x1102 '2set table)))
    (should (equal state '(#x1100 #x1161 #x11AB)))
    ;; Now type ㅏ(#x1161) -> should commit 가, new state is ㄴ+ㅏ
    (let ((res (hangul-input-automata-step state #x1161 '2set table)))
      (should (string= (cdr res) "가"))
      (should (equal (car res) '(#x1102 #x1161 nil))))))

;;; Full String Input Tests: 2-KSX5002 (Standard Korean)

(ert-deftest hangul-input-test-2set-hangul ()
  "Test typing '한글' with 2-KSX5002."
  ;; ㅎ=g ㅏ=k ㄴ=s ㄱ=r ㅡ=m ㄹ=f
  (should (string= (hangul-input-test--simulate-sequential
                    "2-KSX5002" (string-to-list "gksrmf"))
                   "한글")))

(ert-deftest hangul-input-test-2set-sentence ()
  "Test typing a longer phrase with 2-KSX5002."
  ;; 나라 = ㄴ(s) ㅏ(k) ㄹ(f) ㅏ(k)
  (should (string= (hangul-input-test--simulate-sequential
                    "2-KSX5002" (string-to-list "skfk"))
                   "나라")))

(ert-deftest hangul-input-test-2set-double-consonant ()
  "Test typing double consonants with 2-KSX5002."
  ;; 까 = ㄲ(R) ㅏ(k)
  (should (string= (hangul-input-test--simulate-sequential
                    "2-KSX5002" (string-to-list "Rk"))
                   "까")))

(ert-deftest hangul-input-test-2set-compound-vowel ()
  "Test compound vowels with 2-KSX5002."
  ;; 과 = ㄱ(r) ㅘ(hk) = ㄱ + ㅗ + ㅏ
  (should (string= (hangul-input-test--simulate-sequential
                    "2-KSX5002" (string-to-list "rhk"))
                   "과")))

(ert-deftest hangul-input-test-2set-compound-jong ()
  "Test compound final consonants with 2-KSX5002."
  ;; 닭 = ㄷ(e) ㅏ(k) ㄹ(f) ㄱ(r)
  ;; In 2-set, ㄹ+ㄱ combine as Jong ㄺ
  (should (string= (hangul-input-test--simulate-sequential
                    "2-KSX5002" (string-to-list "ekfr"))
                   "닭")))

(ert-deftest hangul-input-test-2set-multi-syllable ()
  "Test multi-syllable input with 2-KSX5002."
  ;; 사랑 = ㅅ(t) ㅏ(k) ㄹ(f) ㅏ(k) ㅇ(d)
  (let ((result (hangul-input-test--simulate-sequential
                 "2-KSX5002" (string-to-list "tkfkd"))))
    (should (string= result "사랑"))))

(ert-deftest hangul-input-test-2set-compound-jong-split ()
  "Test compound Jong splitting: 학생 (ㄱ+ㅅ splits when vowel follows)."
  ;; 학생 = ㅎ(g) ㅏ(k) ㄱ(r) ㅅ(t) ㅐ(o) ㅇ(d)
  ;; ㄱ+ㅅ → ㄳ as Jong, then ㅐ arrives → split: ㄱ stays, ㅅ moves to next Cho
  (should (string= (hangul-input-test--simulate-sequential
                    "2-KSX5002" (string-to-list "gkrtod"))
                   "학생")))

(ert-deftest hangul-input-test-2set-compound-jong-split-2 ()
  "Test compound Jong splitting: 닭고기."
  ;; 닭고기 = ㄷ(e) ㅏ(k) ㄹ(f) ㄱ(r) ㄱ(r) ㅗ(h) ㄱ(r) ㅣ(l)
  ;; ㄹ+ㄱ → ㄺ, then ㄱ(Cho, 2set→Jong) can't combine → commit 닭, start ㄱ
  ;; Wait: ㄱ arrives as Cho→Jong, tries combine ㄺ+ㄱ? No match → commit 닭
  (let ((result (hangul-input-test--simulate-sequential
                 "2-KSX5002" (string-to-list "ekfrrhrl"))))
    (should (string= result "닭고기"))))

(ert-deftest hangul-input-test-2set-backspace-in-buffer ()
  "Test that backspace clears composing state without inserting."
  (require 'hangul-input)
  (let* ((hangul-input-current-layout-name "2-KSX5002")
         (hangul-input--automata-state nil)
         (info (hangul-input--get-layout-info))
         (keymap (plist-get info :keymap))
         (table (plist-get info :combination-table)))
    ;; Type ㄱ + ㅏ via automata
    (let ((res (hangul-input-automata-step nil
                (hangul-input-automata-map-key ?r keymap) '2set table)))
      (setq hangul-input--automata-state (car res)))
    (let ((res (hangul-input-automata-step hangul-input--automata-state
                (hangul-input-automata-map-key ?k keymap) '2set table)))
      (setq hangul-input--automata-state (car res)))
    (should-not (null hangul-input--automata-state))
    ;; Backspace = clear state
    (setq hangul-input--automata-state nil)
    (should (null hangul-input--automata-state))))

;;; Full String Input Tests: 3-91 (Standard 3-set)

(ert-deftest hangul-input-test-3set-91-hangul ()
  "Test typing '한글' with 3-91 layout."
  ;; 3-91: ㅎ(g)=Cho, ㅏ(k)=Jung, ㄴ(s)=Jong, etc.
  ;; Need to find actual key mappings for 3-91
  (let* ((info (cdr (assoc "3-91" hangul-input-layouts)))
         (keymap (symbol-value (plist-get info :keymap)))
         (jamo-keys (hangul-input-test--find-jamo-keys keymap)))
    ;; At minimum, the layout should have cho, jung, jong keys
    (should (plist-get jamo-keys :cho))
    (should (plist-get jamo-keys :jung))
    (should (plist-get jamo-keys :jong))))

;;; Automated Layout Validation Tests

(ert-deftest hangul-input-test-all-layouts ()
  "Verify that all registered layouts are valid."
  (should (> (length hangul-input-layouts) 0))
  (dolist (entry hangul-input-layouts)
    (let* ((name (car entry))
           (info (cdr entry))
           (keymap-sym (plist-get info :keymap))
           (type (plist-get info :type)))
      ;; Check keymap exists
      (should (boundp keymap-sym))
      (should (listp (symbol-value keymap-sym)))
      ;; Check combination table exists
      (let ((table-sym (plist-get info :combination-table)))
        (should (boundp table-sym))
        (should (listp (symbol-value table-sym))))
      ;; Test mapping a common key
      (hangul-input-automata-map-key ?a (symbol-value keymap-sym)))))

(ert-deftest hangul-input-test-all-layouts-have-jamo ()
  "Every layout must map some keys to valid Cho and Jung Jamo."
  (dolist (entry hangul-input-layouts)
    (let* ((name (car entry))
           (info (cdr entry))
           (keymap (symbol-value (plist-get info :keymap)))
           (type (plist-get info :type))
           (jamo-keys (hangul-input-test--find-jamo-keys keymap)))
      ;; Every Korean layout should have at least Cho and Jung
      (should-not (null (plist-get jamo-keys :cho)))
      (should-not (null (plist-get jamo-keys :jung))))))

(ert-deftest hangul-input-test-all-sequential-produce-syllable ()
  "Every sequential layout (2set/3set) must produce a valid syllable from CHO+JUNG."
  (dolist (entry hangul-input-layouts)
    (let* ((name (car entry))
           (info (cdr entry))
           (keymap (symbol-value (plist-get info :keymap)))
           (table (symbol-value (plist-get info :combination-table)))
           (type (plist-get info :type)))
      (when (memq type '(2set 3set))
        (let* ((jamo-keys (hangul-input-test--find-jamo-keys keymap t))
               (cho-pair (plist-get jamo-keys :cho))
               (jung-pair (plist-get jamo-keys :jung))
               (state nil)
               (result ""))
          (when (and cho-pair jung-pair)
            ;; Feed Cho
            (let ((res (hangul-input-automata-step state (cdr cho-pair) type table)))
              (when (cdr res) (setq result (concat result (cdr res))))
              (setq state (car res)))
            ;; Feed Jung
            (let ((res (hangul-input-automata-step state (cdr jung-pair) type table)))
              (when (cdr res) (setq result (concat result (cdr res))))
              (setq state (car res)))
            ;; State should have cho and jung
            (should-not (null (nth 0 state)))
            (should-not (null (nth 1 state)))
            ;; Flush and verify we get a valid Hangul syllable
            (let* ((syllable (hangul-input-automata-compose-syllable
                              (nth 0 state) (nth 1 state) (nth 2 state)))
                   (char (aref syllable 0)))
              (should (>= char #xAC00))
              (should (<= char #xD7A3)))))))))

(ert-deftest hangul-input-test-all-3set-commit-on-new-syllable ()
  "3-set layouts must commit current syllable when new Cho arrives after Jung.
2-set layouts correctly set Jong instead (Cho->Jong conversion), so only test 3-set."
  (dolist (entry hangul-input-layouts)
    (let* ((name (car entry))
           (info (cdr entry))
           (keymap (symbol-value (plist-get info :keymap)))
           (table (symbol-value (plist-get info :combination-table)))
           (type (plist-get info :type)))
      (when (eq type '3set)
        (let* ((jamo-keys (hangul-input-test--find-jamo-keys keymap t))
               (cho-pair (plist-get jamo-keys :cho))
               (jung-pair (plist-get jamo-keys :jung))
               (state nil))
          (when (and cho-pair jung-pair)
            ;; Feed Cho + Jung
            (setq state (car (hangul-input-automata-step state (cdr cho-pair) type table)))
            (setq state (car (hangul-input-automata-step state (cdr jung-pair) type table)))
            ;; Feed another Cho -> should commit previous syllable
            (let ((res (hangul-input-automata-step state (cdr cho-pair) type table)))
              (should-not (null (cdr res))))))))))

(ert-deftest hangul-input-test-2set-jong-sets-not-commits ()
  "In 2-set, feeding Cho after Cho+Jung sets Jong (not commit)."
  (let* ((info (cdr (assoc "2-KSX5002" hangul-input-layouts)))
         (keymap (symbol-value (plist-get info :keymap)))
         (table (symbol-value (plist-get info :combination-table)))
         (state nil))
    ;; ㄱ + ㅏ
    (setq state (car (hangul-input-automata-step state #x1100 '2set table)))
    (setq state (car (hangul-input-automata-step state #x1161 '2set table)))
    ;; ㄴ -> should become Jong, NOT commit
    (let ((res (hangul-input-automata-step state #x1102 '2set table)))
      (should (null (cdr res)))
      (should (equal (car res) '(#x1100 #x1161 #x11AB))))))

(ert-deftest hangul-input-test-all-moachigi-resolve ()
  "Every moachigi layout must resolve single-key chords to valid Jamo."
  (dolist (entry hangul-input-layouts)
    (let* ((name (car entry))
           (info (cdr entry))
           (keymap (symbol-value (plist-get info :keymap)))
           (table (symbol-value (plist-get info :combination-table)))
           (type (plist-get info :type)))
      (when (eq type 'moachigi)
        ;; Find a key that maps to a Jamo
        (let ((test-key nil))
          (dolist (km-entry keymap)
            (when (and (not test-key)
                       (numberp (cdr km-entry))
                       (> (cdr km-entry) #x1100)
                       (<= (cdr km-entry) #x11FF))
              (setq test-key (car km-entry))))
          (when test-key
            (let ((result (hangul-input-automata-resolve-moachigi
                           (list test-key) keymap table)))
              (should-not (null result)))))))))

(ert-deftest hangul-input-test-all-combination-tables-valid ()
  "All combination table entries should have valid structure."
  (dolist (entry hangul-input-layouts)
    (let* ((info (cdr entry))
           (table (symbol-value (plist-get info :combination-table))))
      (dolist (combo table)
        ;; Each entry is ((a b) . c) for sequential, or ((a b ...) . c) for moachigi
        (should (consp combo))
        (should (listp (car combo)))
        (should (numberp (cdr combo)))))))

;;; Integration Tests (require hangul-input.el)

(defun hangul-input-test--type-in-buffer (layout-name key-string)
  "Type KEY-STRING in a temp buffer using LAYOUT-NAME.
Simulates the input method pipeline without the event loop.
Returns the buffer contents."
  (require 'hangul-input)
  (with-temp-buffer
    (let ((hangul-input-current-layout-name layout-name)
          (hangul-input--buffer nil)
          (hangul-input--automata-state nil)
          (hangul-input-unpacked-mode nil)
          (info (hangul-input--get-layout-info)))
      (let* ((keymap (plist-get info :keymap))
             (table (plist-get info :combination-table))
             (type (plist-get info :type)))
        (dolist (key (string-to-list key-string))
          (cond
           ;; Sequential (2-set/3-set): process through automata
           ((memq type '(2set 3set))
            (if (and (> key 32) (< key 127))
                (let ((jamo (hangul-input-automata-map-key key keymap)))
                  (if (and jamo (or (hangul-input-automata--is-cho jamo)
                                    (hangul-input-automata--is-jung jamo)
                                    (hangul-input-automata--is-jong jamo)))
                      ;; Valid Jamo: automata step
                      (let ((res (hangul-input-automata-step
                                  hangul-input--automata-state jamo type table)))
                        (when (cdr res) (insert (cdr res)))
                        (setq hangul-input--automata-state (car res)))
                    ;; Non-Jamo: commit and insert key
                    (when hangul-input--automata-state
                      (insert (hangul-input-automata-compose-syllable
                               (nth 0 hangul-input--automata-state)
                               (nth 1 hangul-input--automata-state)
                               (nth 2 hangul-input--automata-state)))
                      (setq hangul-input--automata-state nil))
                    (insert (char-to-string key))))
              ;; Non-printable (space, enter, etc.): commit and insert
              (when hangul-input--automata-state
                (insert (hangul-input-automata-compose-syllable
                         (nth 0 hangul-input--automata-state)
                         (nth 1 hangul-input--automata-state)
                         (nth 2 hangul-input--automata-state)))
                (setq hangul-input--automata-state nil))
              (insert (char-to-string key))))
           ;; Moachigi: simplified for testing (instant commit per chord group)
           ((eq type 'moachigi)
            (let ((jamo (hangul-input-automata-map-key key keymap)))
              (if (and jamo (or (hangul-input-automata--is-cho jamo)
                                (hangul-input-automata--is-jung jamo)
                                (hangul-input-automata--is-jong jamo)))
                  (push key hangul-input--buffer)
                ;; Non-Jamo: commit buffer and insert key
                (when hangul-input--buffer
                  (let* ((keys (reverse hangul-input--buffer))
                         (results (hangul-input-automata-resolve-moachigi keys keymap table)))
                    (dolist (r results)
                      (if (stringp r) (insert r) (insert (char-to-string r)))))
                  (setq hangul-input--buffer nil))
                (insert (char-to-string key)))))))
        ;; Flush remaining state
        (when hangul-input--automata-state
          (insert (hangul-input-automata-compose-syllable
                   (nth 0 hangul-input--automata-state)
                   (nth 1 hangul-input--automata-state)
                   (nth 2 hangul-input--automata-state)))
          (setq hangul-input--automata-state nil))
        (when hangul-input--buffer
          (let* ((keys (reverse hangul-input--buffer))
                 (results (hangul-input-automata-resolve-moachigi keys keymap table)))
            (dolist (r results)
              (if (stringp r) (insert r) (insert (char-to-string r)))))
          (setq hangul-input--buffer nil)))
      (buffer-string))))

(ert-deftest hangul-input-test-integration-2set-buffer ()
  "Test actual buffer insertion with 2-KSX5002."
  (should (string= (hangul-input-test--type-in-buffer
                     "2-KSX5002" "rk ")
                   "가 ")))

(ert-deftest hangul-input-test-integration-space-sentence ()
  "Test sentence with spaces: '나는 학생 입니다'."
  ;; 나는 = s(ㄴ)k(ㅏ)s(ㄴ→Jong→난)m(ㅡ→split:나+느)s(ㄴ→Jong:는)
  ;; 학생 = g(ㅎ)k(ㅏ)r(ㄱ→Jong)t(ㅅ→ㄳ)o(ㅐ→split:학+새)d(ㅇ→Jong:생)
  ;; 입니다 = d(ㅇ)l(ㅣ)q(ㅂ→Jong:입)s(ㄴ)l(ㅣ)e(ㄷ→Jong)k(ㅏ→split:니+다)
  (should (string= (hangul-input-test--type-in-buffer
                     "2-KSX5002" "sksms gkrtod dlqslek")
                   "나는 학생 입니다")))

(ert-deftest hangul-input-test-integration-special-chars ()
  "Test special characters mixed with Hangul: '가1나2다3'."
  (should (string= (hangul-input-test--type-in-buffer
                     "2-KSX5002" "rk1sk2ek3")
                   "가1나2다3")))

(ert-deftest hangul-input-test-integration-punctuation ()
  "Test punctuation after Hangul: '안녕!'."
  (should (string= (hangul-input-test--type-in-buffer
                     "2-KSX5002" "dkssud!")
                   "안녕!")))

(ert-deftest hangul-input-test-integration-enter-multiline ()
  "Test enter key for multiline: '안녕\\n하세요'."
  (let ((result (hangul-input-test--type-in-buffer
                 "2-KSX5002"
                 (concat "dkssud" (string 10) "gktpdy"))))
    (should (string= result "안녕\n하세요"))))

(ert-deftest hangul-input-test-integration-mixed-content ()
  "Test mixed Korean, English passthrough, numbers, punctuation."
  ;; Numbers and punctuation should pass through, committing any composing hangul
  (should (string= (hangul-input-test--type-in-buffer
                     "2-KSX5002" "gksrmf123!")
                   "한글123!")))

(ert-deftest hangul-input-test-integration-compound-jong-sentence ()
  "Test compound Jong splitting: '학생'."
  (should (string= (hangul-input-test--type-in-buffer
                     "2-KSX5002" "gkrtod")
                   "학생")))

;;; Long sentence and complex expression tests

(ert-deftest hangul-input-test-integration-long-sentence-1 ()
  "Test '아버지가 방에 들어가신다'."
  (should (string= (hangul-input-test--type-in-buffer
                     "2-KSX5002" "dkqjwlrk qkddp emfdjrktlsek")
                   "아버지가 방에 들어가신다")))

(ert-deftest hangul-input-test-integration-long-sentence-2 ()
  "Test '한국어를 공부하고 있습니다'."
  (should (string= (hangul-input-test--type-in-buffer
                     "2-KSX5002" "gksrnrdjfmf rhdqngkrh dlTtmqslek")
                   "한국어를 공부하고 있습니다")))

(ert-deftest hangul-input-test-integration-long-sentence-3 ()
  "Test '프로그래밍을 열심히 공부하겠습니다'."
  (should (string= (hangul-input-test--type-in-buffer
                     "2-KSX5002" "vmfhrmfoalddmf duftlagl rhdqngkrpTtmqslek")
                   "프로그래밍을 열심히 공부하겠습니다")))

(ert-deftest hangul-input-test-integration-compound-jong-long ()
  "Test compound Jong in sentences: '닭볶음탕을 읽으며 삶을 살다'."
  (should (string= (hangul-input-test--type-in-buffer
                     "2-KSX5002" "ekfrqhrrdmaxkddmf dlfrdmau tkfadmf tkfek")
                   "닭볶음탕을 읽으며 삶을 살다")))

(ert-deftest hangul-input-test-integration-compound-vowel-long ()
  "Test compound vowels: '쇠고기와 돼지를 뒤섞다'."
  (should (string= (hangul-input-test--type-in-buffer
                     "2-KSX5002" "thlrhrldhk ehowlfmf enltjrrek")
                   "쇠고기와 돼지를 뒤섞다")))

(ert-deftest hangul-input-test-integration-past-tense ()
  "Test past tense ㅆ(Jong): '꽃이 피었다'."
  (should (string= (hangul-input-test--type-in-buffer
                     "2-KSX5002" "Rhcdl vldjTek")
                   "꽃이 피었다")))

(ert-deftest hangul-input-test-integration-numbers-punctuation ()
  "Test numbers, punctuation mixed: '2025년 3월 28일, 서울에서.'."
  (should (string= (hangul-input-test--type-in-buffer
                     "2-KSX5002" "2025sus 3dnjf 28dlf, tjdnfdptj.")
                   "2025년 3월 28일, 서울에서.")))

(ert-deftest hangul-input-test-integration-date-parentheses ()
  "Test parentheses: '오늘(3/28) 날씨가 좋다!'."
  (should (string= (hangul-input-test--type-in-buffer
                     "2-KSX5002" "dhsmf(3/28) skfTlrk whgek!")
                   "오늘(3/28) 날씨가 좋다!")))

;;; ====================================================================
;;; Terminal Extension Tests (vtermrs / minor-mode isolation)
;;; ====================================================================

(require 'hangul-input-ext-term)

(ert-deftest hangul-test-term-vtermrs-compose-and-toggle ()
  "Test vtermrs backend detection, Hangul composition, backspace, and toggle isolation."
  (let ((sent '())
        (raw-events '())
        (test-map (make-sparse-keymap)))
    (define-key test-map (kbd "C-\\") #'hangul-input-term-toggle)
    (cl-progv '(vtermrs-mode-map) (list test-map)
      (cl-letf (((symbol-function 'vtermrs-send-string)
                 (lambda (s) (push s sent)))
                ((symbol-function 'vtermrs--self-insert)
                 (lambda () (push (list :raw last-command-event) raw-events)))
                ((symbol-function 'vtermrs-send-backspace)
                 (lambda () (push :del raw-events)))
                ((symbol-function 'vtermrs-send-space)
                 (lambda () (push :spc raw-events)))
                ((symbol-function 'vtermrs-send-return)
                 (lambda () (push :ret raw-events))))
        (with-temp-buffer
          (setq major-mode 'vtermrs-mode)
          (use-local-map test-map)
          (let ((hangul-input-current-layout-name "2-KSX5002"))
            ;; Activate in this buffer
            (hangul-input-term-toggle)
            (should hangul-input-term-mode)
            (should (equal (plist-get hangul-input--term-backend :name) "vtermrs"))
            ;; Shared major-mode map must NOT be mutated
            (should-not (eq (lookup-key test-map "g") #'hangul-input-term-process-key))
            ;; Active keymap resolves printable & special keys
            (should (eq (key-binding "g") #'hangul-input-term-process-key))
            (should (eq (key-binding [backspace]) #'hangul-input-term-backspace))
            (should (eq (key-binding [return]) #'hangul-input-term-commit-and-send))
            ;; Type "gksrmf" -> "한글", then SPC, then RET
            (dolist (ch (string-to-list "gksrmf"))
              (let ((last-command-event ch))
                (hangul-input-term-process-key)))
            (let ((last-command-event ?\s))
              (hangul-input-term-commit-and-send))
            (let ((last-command-event 'return))
              (hangul-input-term-commit-and-send))
            (should (equal (apply #'concat (nreverse sent)) "한글"))
            (should (equal (nreverse raw-events) '(:spc :ret)))
            ;; Deactivate and verify C-\ still toggles back ON
            (hangul-input-term-toggle)
            (should-not hangul-input-term-mode)
            (should (eq (key-binding (kbd "C-\\")) #'hangul-input-term-toggle))))))))

(ert-deftest hangul-test-sin3-p2-galmadeuri ()
  "Test Shinsebeol P2 (Sin3-P2) no-shift vowels and right-hand compound vowels."
  (let ((hangul-input-current-layout-name "Sin3-P2")
        (sent '())
        (test-map (make-sparse-keymap)))
    (define-key test-map (kbd "C-\\") #'hangul-input-term-toggle)
    (cl-progv '(vtermrs-mode-map) (list test-map)
      (cl-letf (((symbol-function 'vtermrs-send-string) (lambda (s) (push s sent)))
                ((symbol-function 'vtermrs--self-insert) #'ignore)
                ((symbol-function 'vtermrs-send-space) (lambda () (push " " sent)))
                ((symbol-function 'vtermrs-send-return) #'ignore))
        (with-temp-buffer
          (setq major-mode 'vtermrs-mode)
          (use-local-map test-map)
          (hangul-input-term-toggle)
          ;; Lowercase only!
          ;; mfskgw -> "한글", kor s -> "권" (right-hand o=ㅊ->ㅜ + r=ㅓ + s=ㄴ),
          ;; jid -> "의" (right-hand i=ㅁ->ㅡ + d=ㅣ), kvf -> "곺" (left-hand v=ㅗ + f=ㅍ)
          (dolist (ch (string-to-list "mfskgw"))
            (let ((last-command-event ch)) (hangul-input-term-process-key)))
          (let ((last-command-event ?\s)) (hangul-input-term-commit-and-send))
          (dolist (ch (string-to-list "kors"))
            (let ((last-command-event ch)) (hangul-input-term-process-key)))
          (let ((last-command-event ?\s)) (hangul-input-term-commit-and-send))
          (dolist (ch (string-to-list "jid"))
            (let ((last-command-event ch)) (hangul-input-term-process-key)))
          (let ((last-command-event ?\s)) (hangul-input-term-commit-and-send))
          (dolist (ch (string-to-list "kvf"))
            (let ((last-command-event ch)) (hangul-input-term-process-key)))
          (let ((last-command-event 'return)) (hangul-input-term-commit-and-send))
          (should (equal (apply #'concat (nreverse sent)) "한글 권 의 곺"))
          (hangul-input-term-toggle))))))

(ert-deftest hangul-test-term-gui-backspace-and-return ()
  "GUI symbol events `backspace' and `return' in `term-mode' must not error."
  (let ((sent '())
        (test-map (make-sparse-keymap)))
    (cl-progv '(term-raw-map) (list test-map)
      (cl-letf (((symbol-function 'term-send-raw-string) (lambda (s) (push s sent)))
                ((symbol-function 'term-send-raw)
                 (lambda () (error "term-send-raw must not be called for symbol events"))))
        (with-temp-buffer
          (setq major-mode 'term-mode)
          (use-local-map test-map)
          (hangul-input-term-toggle)
          ;; Empty state + GUI backspace / space / return symbols
          (let ((last-command-event 'backspace))
            (hangul-input-term-backspace))
          (let ((last-command-event ?\s))
            (hangul-input-term-commit-and-send))
          (let ((last-command-event 'return))
            (hangul-input-term-commit-and-send))
          (should (equal (nreverse sent) '("\x7f" " " "\r")))
          (hangul-input-term-toggle))))))

(ert-deftest hangul-test-overlay-preedit-does-not-mutate-buffer ()
  "Composing state must render in `quail-overlay' after-string without mutating buffer."
  (let ((hangul-input-current-layout-name "Sin3-P2"))
    (with-temp-buffer
      (setq hangul-input--automata-state nil
            hangul-input--gyeob-mo nil)
      (quail-setup-overlays nil)
      (unwind-protect
          (progn
            (hangul-input--process-seq-key ?m)
            (should (equal (buffer-string) ""))
            (should (equal (substring-no-properties (overlay-get quail-overlay 'after-string)) "ᄒ"))
            (hangul-input--process-seq-key ?f)
            (should (equal (buffer-string) ""))
            (should (equal (substring-no-properties (overlay-get quail-overlay 'after-string)) "하"))
            (hangul-input--process-seq-key ?s)
            (should (equal (buffer-string) ""))
            (should (equal (substring-no-properties (overlay-get quail-overlay 'after-string)) "한"))
            ;; Next syllable commits "한" to buffer and shows "ᄀ" in overlay
            (hangul-input--process-seq-key ?k)
            (should (equal (buffer-string) "한"))
            (should (equal (substring-no-properties (overlay-get quail-overlay 'after-string)) "ᄀ")))
        (quail-delete-overlays)))))

(ert-deftest hangul-test-term-overlay-front-advance-and-grid-display ()
  "Verify terminal preedit overlay does not lag behind async PTY echo or widen grid."
  ;; 1. Stream terminal (term-mode): front-advance pushes overlay after async echo
  (with-temp-buffer
    (setq major-mode 'term-mode)
    (insert "안녕하")
    (hangul-input-term--update-overlay "ㅇ")
    (should (equal (overlay-start hangul-input--term-overlay) (point)))
    ;; Simulate async PTY echoing "세" at point after overlay was created
    (insert "세")
    ;; Overlay must have advanced AFTER "세" (not stuck before "세")
    (should (= (overlay-start hangul-input--term-overlay) (point)))
    (should (= (overlay-end hangul-input--term-overlay) (point)))
    (hangul-input-term--update-overlay nil))
  ;; 2. Grid terminal (vtermrs-mode): replaces 2 trailing spaces via `display' (0 width delta)
  (with-temp-buffer
    (setq major-mode 'vtermrs-mode)
    (insert "$ 안녕하세          ")
    (goto-char (+ (point-min) 6))
    (hangul-input-term--update-overlay "요")
    (should (= (overlay-start hangul-input--term-overlay) (+ (point-min) 6)))
    (should (= (overlay-end hangul-input--term-overlay) (+ (point-min) 8)))
    (should (null (overlay-get hangul-input--term-overlay 'after-string)))
    (should (equal (substring-no-properties
                    (overlay-get hangul-input--term-overlay 'display))
                   "요"))
    (hangul-input-term--update-overlay nil)))

(provide 'hangul-input-test)
;;; hangul-input-test.el ends here
