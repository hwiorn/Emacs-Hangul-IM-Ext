;;; hangul-input-test.el --- Tests for hangul-input -*- lexical-binding: t; -*-

(require 'ert)
(require 'hangul-input-automata)
(require 'hangul-input-data)

(ert-deftest hangul-input-test-map-key ()
  "Test key mapping."
  (should (= (hangul-input-automata-map-key ?F hangul-input-K3-Anmatae-layout) #x1100)) ; ㄱ
  (should (= (hangul-input-automata-map-key ?D hangul-input-K3-Anmatae-layout) #x1103)) ; ㄷ
  (should (= (hangul-input-automata-map-key ?R hangul-input-K3-Anmatae-layout) #x1105)) ; ㄹ
  (should (= (hangul-input-automata-map-key ?G hangul-input-K3-Anmatae-layout) #x114c))) ; ᅌ

(ert-deftest hangul-input-test-resolve-moachigi-consonants ()
  "Test resolving consonant chords."
  ;; ㄱ + ㄷ = ㄸ
  (let ((res (hangul-input-automata-resolve-moachigi '(?F ?D) hangul-input-K3-Anmatae-layout hangul-input-K3-Anmatae-combination-table)))
    (should (equal res '(#x1104))))
  
  ;; Order shouldn't matter: ㄷ + ㄱ = ㄸ
  (let ((res (hangul-input-automata-resolve-moachigi '(?D ?F) hangul-input-K3-Anmatae-layout hangul-input-K3-Anmatae-combination-table)))
    (should (equal res '(#x1104)))))

(ert-deftest hangul-input-test-resolve-moachigi-vowels ()
  "Test resolving vowel chords."
  ;; ㅏ (#x1161) is j (lowercase)
  ;; ㅣ (#x1175) is K
  ;; ㅗ (#x1169) is L
  
  ;; ㅗ + ㅏ + ㅣ = ㅙ (#x116B)
  (let ((res (hangul-input-automata-resolve-moachigi '(?L ?j ?K) hangul-input-K3-Anmatae-layout hangul-input-K3-Anmatae-combination-table)))
    (should (equal res '(#x116B)))))

(ert-deftest hangul-input-test-resolve-moachigi-complex ()
  "Test complex final consonant chords."
  ;; . -> ㄹ (#x11af)
  ;; / -> ㅎ (#x11c2)
  ;; X -> ㄷ (#x11ae)
  ;; Combined: ㄷ + ㄹ + ㅎ = ㄾ (#x11B4)
  (let ((res (hangul-input-automata-resolve-moachigi '(?\. ?/ ?X) hangul-input-K3-Anmatae-layout hangul-input-K3-Anmatae-combination-table)))
    (should (equal res '(#x11B4)))))

(ert-deftest hangul-input-test-compose-syllable ()
  "Test composing syllable from Jamo list."
  ;; ㄱ (#x1100) + ㅏ (#x1161) = 가 (#xAC00)
  (should (string= (hangul-input-automata-compose-syllable #x1100 #x1161) "가"))
  
  ;; ㄱ + ㅏ + ㄱ (#x11A8) = 각 (#xAC01)
  (should (string= (hangul-input-automata-compose-syllable #x1100 #x1161 #x11A8) "각")))

(ert-deftest hangul-input-test-automata-step-2set ()
  "Test sequential automata for 2-set."
  (let ((state nil)
        (table hangul-input-hangeul-combination-table-default))
    ;; ㄱ
    (setq state (car (hangul-input-automata-step state #x1100 '2set table)))
    (should (equal state '(#x1100 nil nil)))
    
    ;; ㅏ
    (setq state (car (hangul-input-automata-step state #x1161 '2set table)))
    (should (equal state '(#x1100 #x1161 nil)))
    
    ;; ㄴ (Input as Cho #x1102, converted to Jong #x11AB)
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
    
    ;; ㄴ (Jong #x11AB)
    (setq state (car (hangul-input-automata-step state #x11AB '3set table)))
    (should (equal state '(#x1100 #x1161 #x11AB)))))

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
      
      ;; Check combination table if needed
      (when (eq type 'moachigi)
        (let ((table-sym (plist-get info :combination-table)))
          (should (boundp table-sym))
          (should (listp (symbol-value table-sym)))))
      
      ;; Test mapping a common key (e.g. 'a' = 97)
      ;; Just ensure it doesn't signal an error
      (hangul-input-automata-map-key ?a (symbol-value keymap-sym)))))
