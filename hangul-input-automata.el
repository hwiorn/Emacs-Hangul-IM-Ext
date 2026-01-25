;;; hangul-input-automata.el --- Automata logic for Hangul Input -*- lexical-binding: t; -*-

;; Copyright (C) 2026  OpenCode

;;; Commentary:
;; Core logic for Hangul composition and Ahnmatae chording.

;;; Code:

(require 'hangul-input-data)

;;; Jamo Classification & Conversion

(defun hangul-input-automata--is-cho (char)
  (and (>= char #x1100) (<= char #x115E)))

(defun hangul-input-automata--is-jung (char)
  (and (>= char #x1161) (<= char #x11A7)))

(defun hangul-input-automata--is-jong (char)
  (and (>= char #x11A8) (<= char #x11FF)))

(defconst hangul-input-automata--cho-to-jong-map
  '((#x1100 . #x11A8) (#x1101 . #x11A9) (#x1102 . #x11AB)
    (#x1103 . #x11AE) (#x1105 . #x11AF) (#x1106 . #x11B7)
    (#x1107 . #x11B8) (#x1109 . #x11BA) (#x110A . #x11BB)
    (#x110B . #x11BC) (#x110C . #x11BD) (#x110E . #x11BE)
    (#x110F . #x11BF) (#x1110 . #x11C0) (#x1111 . #x11C1)
    (#x1112 . #x11C2)))

(defun hangul-input-automata--cho-to-jong (cho)
  (cdr (assoc cho hangul-input-automata--cho-to-jong-map)))

;;; Composition

(defvar hangul-input-automata-nfd-mode nil
  "If non-nil, compose syllables as NFD (Jamo sequence) instead of NFC.")

(defun hangul-input-automata-compose-syllable (cho jung &optional jong)
  "Compose Jamo into a Hangul syllable."
  (if hangul-input-automata-nfd-mode
      ;; NFD Mode: Return sequence of Jamos
      (concat (if cho (char-to-string cho) "")
              (if jung (char-to-string jung) "")
              (if jong (char-to-string jong) ""))
    ;; NFC Mode: Compose to Syllable
    (if (and cho jung)
        (let* ((cho-idx (- cho #x1100))
               (jung-idx (- jung #x1161))
               (jong-idx (if jong (- jong #x11A7) 0))
               (code (+ #xAC00
                        (* cho-idx 588)
                        (* jung-idx 28)
                        jong-idx)))
          (char-to-string code))
      ;; Fallback for partials
      (concat (if cho (char-to-string cho) "")
              (if jung (char-to-string jung) "")
              (if jong (char-to-string jong) "")))))

(defun hangul-input-automata-combine (a b table)
  "Try to combine A and B using TABLE. Returns combined char or nil."
  (cdr (assoc (list a b) table)))

;;; Moachigi Logic

(defun hangul-input-automata--sort-jamos (jamos)
  "Sort JAMOS list for canonical lookup."
  (sort (copy-sequence jamos) #'<))

(defun hangul-input-automata-map-key (key keymap)
  "Map KEY code to Jamo code using KEYMAP."
  (cdr (assoc key keymap)))

(defun hangul-input-automata-resolve-moachigi (keys keymap table)
  "Resolve a list of KEYS using KEYMAP and TABLE."
  (let* ((jamos (delq nil (mapcar (lambda (k) (hangul-input-automata-map-key k keymap)) keys)))
         (sorted-jamos (hangul-input-automata--sort-jamos jamos))
         (combo (assoc sorted-jamos table)))
    (if combo
        (list (cdr combo))
      (if jamos
          (list (apply #'string jamos)) ; Simplified fallback
        (list (apply #'string keys))))))

;;; Sequential Automata Logic

(defun hangul-input-automata-step (state char layout-type table)
  "Step the automata.
STATE is (CHO JUNG JONG).
CHAR is the new input Jamo.
LAYOUT-TYPE is '2set or '3set.
TABLE is the combination table.

Returns (NEW-STATE . COMMITTED-STRING)."
  (let ((cho (nth 0 state))
        (jung (nth 1 state))
        (jong (nth 2 state))
        (commit nil)
        (new-state nil))
    
    (cond
     ;; 1. Input is Consonant
     ((or (hangul-input-automata--is-cho char)
          (hangul-input-automata--is-jong char)
          (and (eq layout-type '2set) (hangul-input-automata--cho-to-jong char)))
      (let ((as-jong (if (hangul-input-automata--is-jong char) char
                       (if (eq layout-type '2set) (hangul-input-automata--cho-to-jong char) nil))))
        (cond
         ;; Case 1.1: Have Jung and Jong -> Try combining Jong
         ((and jung jong)
          (let ((combined (if as-jong (hangul-input-automata-combine jong as-jong table) nil)))
            (if combined
                (setq new-state (list cho jung combined))
              ;; Commit current, start new
              (setq commit (hangul-input-automata-compose-syllable cho jung jong))
              (setq new-state (list char nil nil)))))
         
         ;; Case 1.2: Have Jung, No Jong -> Try setting Jong
         ((and jung (not jong))
          (if as-jong
              (setq new-state (list cho jung as-jong))
            ;; Cannot be Jong (e.g. ㄸ in 2-set?), Commit, start new
            (setq commit (hangul-input-automata-compose-syllable cho jung nil))
            (setq new-state (list char nil nil))))
         
         ;; Case 1.3: No Jung -> Try combining Cho
         ((not jung)
          (if cho
              (let ((combined (hangul-input-automata-combine cho char table)))
                (if combined
                    (setq new-state (list combined nil nil))
                  (setq commit (char-to-string cho))
                  (setq new-state (list char nil nil))))
            (setq new-state (list char nil nil)))))))

     ;; 2. Input is Vowel
     ((hangul-input-automata--is-jung char)
      (cond
       ;; Case 2.1: Have Jong -> Split Jong if possible, or move Jong to next Cho
       (jong
        ;; Check if Jong is a combination? (Not implemented in simple table, need reverse lookup)
        ;; Simplified: Commit current, start new with char as Jung.
        ;; BUT: if Jong is single, it might move to next syllable as Cho!
        ;; E.g. 각 + ㅏ -> 가 + 가.
        ;; I need jong-to-cho mapping.
        ;; And split double jong: 닭 + ㅏ -> 달 + 가.
        ;; This requires a decomposition table.
        ;; For now, simplified: Commit current, start new.
        ;; Implementing "Jong moves to Cho":
        (let ((jong-cho (if (eq layout-type '2set) 
                            (car (rassoc jong hangul-input-automata--cho-to-jong-map)) ; Reverse lookup
                          nil))) ; 3-set doesn't move? 3-set vowels are distinct.
          ;; Actually 3-set vowels are typed separately.
          ;; If 2-set:
          (if (and (eq layout-type '2set) jong-cho)
              (progn
                (setq commit (hangul-input-automata-compose-syllable cho jung nil))
                (setq new-state (list jong-cho char nil)))
            ;; If double consonant, we need to split.
            ;; (Not implemented yet, just commit)
            (setq commit (hangul-input-automata-compose-syllable cho jung jong))
            (setq new-state (list nil char nil)))))

       ;; Case 2.2: Have Jung -> Try combining Jung
       (jung
        (let ((combined (hangul-input-automata-combine jung char table)))
          (if combined
              (setq new-state (list cho combined nil))
            (setq commit (hangul-input-automata-compose-syllable cho jung nil))
            (setq new-state (list nil char nil)))))

       ;; Case 2.3: No Jung -> Set Jung
       ((not jung)
        (if cho
            (setq new-state (list cho char nil))
          (setq new-state (list nil char nil))))))
     
     ;; 3. Other (should not happen if mapped correctly)
     (t
      (setq commit (char-to-string char))
      (setq new-state state)))

    (cons new-state commit)))

(provide 'hangul-input-automata)
