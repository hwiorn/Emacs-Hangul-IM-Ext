;;; hangul-input-data.el --- Data tables for Hangul Input -*- lexical-binding: t; -*-

;; Copyright (C) 2026  OpenCode

;;; Commentary:
;; Auto-generated from Online-HanGeul-IME source.

;;; Code:

(defun hangul-input--make-keymap (start-char codes)
  "Create a keymap alist from CODES starting at START-CHAR."
  (let ((map nil) (i 0))
    (dolist (code codes)
      (push (cons (+ start-char i) code) map)
      (setq i (1+ i)))
    (nreverse map)))

(defconst hangul-input-En-Dvorak-layout-codes
  '(33 95 35 36 37 38 45 40 41 42 125 119 91 118 122 48 49 50 51 52 53 54 55 56 57 83 115 87 93 86 90 64 65 88 74 69 62 85 73 68 67 72 84 78 77 66 82 76 34 80 79 89 71 75 60 81 70 58 47 92 61 94 123 96 97 120 106 101 46 117 105 100 99 104 116 110 109 98 114 108 39 112 111 121 103 107 44 113 102 59 63 124 43 126))
(defconst hangul-input-En-Dvorak-layout
  (hangul-input--make-keymap #x21 hangul-input-En-Dvorak-layout-codes))

(defconst hangul-input-En-Colemak-layout-codes
  '(33 34 35 36 37 38 39 40 41 42 43 44 45 46 47 48 49 50 51 52 53 54 55 56 57 79 111 60 61 62 63 64 65 66 67 83 70 84 68 72 85 78 69 73 77 75 89 58 81 80 82 71 76 86 87 88 74 90 91 92 93 94 95 96 97 98 99 115 102 116 100 104 117 110 101 105 109 107 121 59 113 112 114 103 108 118 119 120 106 122 123 124 125 126))
(defconst hangul-input-En-Colemak-layout
  (hangul-input--make-keymap #x21 hangul-input-En-Colemak-layout-codes))

(defconst hangul-input-En-Workman-layout-codes
  '(#x21 #x22 #x23 #x24 #x25 #x26 #x27 #x28 #x29 #x2A #x2B #x2C #x2D #x2E #x2F #x30 #x31 #x32 #x33 #x34 #x35 #x36 #x37 #x38 #x39 #x49 #x69 #x3C #x3D #x3E #x3F #x40 #x41 #x56 #x4D #x48 #x52 #x54 #x47 #x59 #x55 #x4E #x45 #x4F #x4C #x4B #x50 #x3A #x51 #x57 #x53 #x42 #x46 #x43 #x44 #x58 #x4A #x5A #x5B #x5C #x5D #x5E #x5F #x60 #x61 #x76 #x6D #x68 #x72 #x74 #x67 #x79 #x75 #x6E #x65 #x6F #x6C #x6B #x70 #x3B #x71 #x77 #x73 #x62 #x66 #x63 #x64 #x78 #x6A #x7A #x7B #x7C #x7D #x7E))
(defconst hangul-input-En-Workman-layout
  (hangul-input--make-keymap #x21 hangul-input-En-Workman-layout-codes))

(defconst hangul-input-K2-KSX5002-layout-codes
  '(#x0021 #x0022 #x0023 #x0024 #x0025 #x0026 #x0027 #x0028 #x0029 #x002A #x002B #x002C #x002D #x002E #x002F #x0030 #x0031 #x0032 #x0033 #x0034 #x0035 #x0036 #x0037 #x0038 #x0039 #x003A #x003B #x003C #x003D #x003E #x003F #x0040 #x1106 #x1172 #x110E #x110B #x1104 #x1105 #x1112 #x1169 #x1163 #x1165 #x1161 #x1175 #x1173 #x116E #x1164 #x1168 #x1108 #x1101 #x1102 #x110A #x1167 #x1111 #x110D #x1110 #x116D #x110F #x005B #x005C #x005D #x005E #x005F #x0060 #x1106 #x1172 #x110E #x110B #x1103 #x1105 #x1112 #x1169 #x1163 #x1165 #x1161 #x1175 #x1173 #x116E #x1162 #x1166 #x1107 #x1100 #x1102 #x1109 #x1167 #x1111 #x110C #x1110 #x116D #x110F #x007B #x007C #x007D #x007E))
(defconst hangul-input-K2-KSX5002-layout
  (hangul-input--make-keymap #x21 hangul-input-K2-KSX5002-layout-codes))

(defconst hangul-input-K2-KSX5002-y-layout-codes
  '(#x0021 #x0022 #x0023 #x0024 #x0025 #x0026 #x0027 #x0028 #x0029 #x002A #x002B #x002C #x002D #x002E #x002F #x0030 #x0031 #x0032 #x0033 #x0034 #x0035 #x0036 #x0037 #x0038 #x0039 #x003A #x003B #x003C #x003D #x003E #x003F #x0040 #x1140 #x1154 #x114E #x114C #x1104 #x001B #x1159 #x1169 #x302E #x1160 #x119E #x1175 #x1173 #x1155 #x1164 #x1168 #x1108 #x1101 #x1102 #x110A #x302F #x1150 #x110D #x113E #x116D #x113C #x005B #x005C #x005D #x005E #x005F #x0060 #x1106 #x1172 #x110E #x110B #x1103 #x1105 #x1112 #x1169 #x1163 #x1165 #x1161 #x1175 #x1173 #x116E #x1162 #x1166 #x1107 #x1100 #x1102 #x1109 #x1167 #x1111 #x110C #x1110 #x116D #x110F #x007B #x007C #x007D #x007E))
(defconst hangul-input-K2-KSX5002-y-layout
  (hangul-input--make-keymap #x21 hangul-input-K2-KSX5002-y-layout-codes))

(defconst hangul-input-K2-KPS9256-layout-codes
  '(#x0021 #x0022 #x0023 #x0024 #x0025 #x0026 #x0027 #x0028 #x0029 #x002A #x002B #x002C #x002D #x002E #x002F #x0030 #x0031 #x0032 #x0033 #x0034 #x0035 #x0036 #x0037 #x0038 #x0039 #x003A #x003B #x003C #x003D #x003E #x003F #x0040 #x110D #x1172 #x110E #x110B #x1104 #x1102 #x110A #x1169 #x1165 #x1161 #x1175 #x1173 #x1163 #x116D #x1164 #x1168 #x1108 #x1105 #x1101 #x1112 #x116E #x1111 #x1106 #x1110 #x1167 #x110F #x005B #x005C #x005D #x005E #x005F #x0060 #x110C #x1172 #x110E #x110B #x1103 #x1102 #x1109 #x1169 #x1165 #x1161 #x1175 #x1173 #x1163 #x116D #x1162 #x1166 #x1107 #x1105 #x1100 #x1112 #x116E #x1111 #x1106 #x1110 #x1167 #x110F #x007B #x007C #x007D #x007E))
(defconst hangul-input-K2-KPS9256-layout
  (hangul-input--make-keymap #x21 hangul-input-K2-KPS9256-layout-codes))

(defconst hangul-input-K3-90-layout-codes
  '(#x11BD #x0022 #x0023 #x0024 #x0025 #x0026 #x1110 #x0028 #x0029 #x002A #x002B #x002C #x002D #x002E #x1169 #x110F #x11C2 #x11BB #x11B8 #x116D #x1172 #x1163 #x1168 #x1174 #x116E #x003A #x1107 #x0032 #x003D #x0033 #x003F #x0040 #x11AE #x0021 #x11B1 #x11B0 #x11BF #x11A9 #x002F #x0027 #x0038 #x0034 #x0035 #x0036 #x0031 #x0030 #x0039 #x003E #x11C1 #x1164 #x11AD #x003B #x0037 #x11B6 #x11C0 #x11B9 #x003C #x11BE #x005B #x005C #x005D #x005E #x005F #x0060 #x11BC #x116E #x1166 #x1175 #x1167 #x1161 #x1173 #x1102 #x1106 #x110B #x1100 #x110C #x1112 #x1109 #x110E #x1111 #x11BA #x1162 #x11AB #x1165 #x1103 #x1169 #x11AF #x11A8 #x1105 #x11B7 #x007B #x007C #x007D #x007E))
(defconst hangul-input-K3-90-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-90-layout-codes))

(defconst hangul-input-K3-91-layout-codes
  '(#x11A9 #x00B7 #x11BD #x11B5 #x11B4 #x201C #x1110 #x0027 #x007E #x201d #x002B #x002C #x0029 #x002E #x1169 #x110F #x11C2 #x11BB #x11B8 #x116D #x1172 #x1163 #x1168 #x1174 #x116E #x0034 #x1107 #x002C #x003E #x002E #x0021 #x11B0 #x11AE #x003F #x11BF #x11B2 #x11AC #x11B1 #x1164 #x0030 #x0037 #x0031 #x0032 #x0033 #x0022 #x002D #x0038 #x0039 #x11C1 #x11B6 #x11AD #x11B3 #x0036 #x11AA #x11C0 #x11B9 #x0035 #x11BE #x0028 #x003A #x003C #x003D #x003B #x002A #x11BC #x116E #x1166 #x1175 #x1167 #x1161 #x1173 #x1102 #x1106 #x110B #x1100 #x110C #x1112 #x1109 #x110E #x1111 #x11BA #x1162 #x11AB #x1165 #x1103 #x1169 #x11AF #x11A8 #x1105 #x11B7 #x0025 #x005C #x002F #x203B))
(defconst hangul-input-K3-91-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-91-layout-codes))

(defconst hangul-input-K3-91-extended-layout-codes
  '(((#xFFE5) (#x0000)) ((#x2019) (#x0000)) ((#x0023) (#x0000)) ((#x0024) (#x0000)) ((#xACF5) (#x0000)) ((#x2026) (#x0000)) ((#x300D) (#x0000)) ((#x25B2) (#x0000)) ((#x00B0) (#x0000)) ((#x002A) (#x0000)) ((#x003D) (#x0000)) ((#x003C) (#x0000)) ((#x2610) (#x0000)) ((#x003E) (#x0000)) ((#x25FE) (#x0000)) ((#x2070) (#x0000)) ((#x00B9) (#x0000)) ((#x00B2) (#x0000)) ((#x00B3) (#x0000)) ((#x2074) (#x0000)) ((#x2075) (#x0000)) ((#x2076) (#x0000)) ((#x2077) (#x0000)) ((#x2078) (#x0000)) ((#x2079) (#x0000)) ((#x2018) (#x0000)) ((#x300C) (#x0000)) ((#xFFE6) (#x0000)) ((#x2713) (#x0000)) ((#x2015) (#x0000)) ((#x00B1) (#x0000)) ((#x0040) (#x0000)) ((#x0041) (#x0000)) ((#x0042) (#x0000)) ((#x0043) (#x0000)) ((#x0044) (#x0000)) ((#x0045) (#x0000)) ((#x0046) (#x0000)) ((#x0047) (#x0000)) ((#x0048) (#x0000)) ((#x0049) (#x0000)) ((#x004A) (#x0000)) ((#x004B) (#x0000)) ((#x004C) (#x0000)) ((#x004D) (#x0000)) ((#x004E) (#x0000)) ((#x004F) (#x0000)) ((#x0050) (#x0000)) ((#x0051) (#x0000)) ((#x0052) (#x0000)) ((#x0053) (#x0000)) ((#x0054) (#x0000)) ((#x0055) (#x0000)) ((#x0056) (#x0000)) ((#x0057) (#x0000)) ((#x0058) (#x0000)) ((#x0059) (#x0000)) ((#x005A) (#x0000)) ((#x005B) (#x0000)) ((#x005C) (#x0000)) ((#x005D) (#x0000)) ((#x2731) (#x0000)) ((#x007E) (#x0000)) ((#x0000) (#x0000)) ((#x0061) (#x0000)) ((#x0062) (#x0000)) ((#x0063) (#x0000)) ((#x0064) (#x0000)) ((#x0065) (#x0000)) ((#x0066) (#x0000)) ((#x0067) (#x0000)) ((#x0068) (#x0000)) ((#x0069) (#x0000)) ((#x006A) (#x0000)) ((#x006B) (#x0000)) ((#x006C) (#x0000)) ((#x006D) (#x0000)) ((#x006E) (#x0000)) ((#x006F) (#x0000)) ((#x0070) (#x0000)) ((#x0071) (#x0000)) ((#x0072) (#x0000)) ((#x0073) (#x0000)) ((#x0074) (#x0000)) ((#x0075) (#x0000)) ((#x0076) (#x0000)) ((#x0077) (#x0000)) ((#x0078) (#x0000)) ((#x0079) (#x0000)) ((#x007A) (#x0000)) ((#x300C) (#x0000)) ((#x007C) (#x0000)) ((#x300D) (#x0000)) ((#x0000) (#x0000))))
(defconst hangul-input-K3-91-extended-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-91-extended-layout-codes))

(defconst hangul-input-K3-93y-layout-codes
  '(#x11BD #x0022 #x0023 #x0024 #x0025 #x0026 #x1110 #x0028 #x0029 #x002A #x002B #x002C #x002D #x002E #x1169 #x110F #x11C2 #x11BB #x11B8 #x116D #x1172 #x1163 #x1168 #x1174 #x116E #x003A #x1107 #x113C #x003D #x113E #x003F #x11EB #x11AE #x0021 #x11B1 #x11B0 #x11BF #x11A9 #x119E #x0027 #x1154 #x114C #x114E #x1150 #x1159 #x1140 #x1155 #x0000 #x11C1 #x1164 #x11AD #x003B #x302E #x11B6 #x11C0 #x11B9 #x302F #x11BE #x005B #x005C #x005D #x005E #x005F #x11F9 #x11BC #x116E #x1166 #x1175 #x1167 #x1161 #x1173 #x1102 #x1106 #x110B #x1100 #x110C #x1112 #x1109 #x110E #x1111 #x11BA #x1162 #x11AB #x1165 #x1103 #x1169 #x11AF #x11A8 #x1105 #x11B7 #x007B #x007C #x007D #x11F0))
(defconst hangul-input-K3-93y-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-93y-layout-codes))

(defconst hangul-input-K3-3-91-noshift-layout-codes
  '(#x11A9 #x00B7 #x11BD #x11B5 #x11B4 #x201C #x1110 #x0027 #x007E #x201D #x002B #x002C #x0029 #x002E #x116C #x110F #x11C2 #x11BB #x11B8 #x116D #x1172 #x1163 #x1168 #x1174 #x1171 #x0034 #x1107 #x002C #x003E #x002E #x0021 #x11B0 #x11AE #x003F #x11BF #x11B2 #x11AC #x11B1 #x1164 #x0030 #x0037 #x0031 #x0032 #x0033 #x0022 #x002D #x0038 #x0039 #x11C1 #x11B6 #x11AD #x11B3 #x0036 #x11AA #x11C0 #x11B9 #x0035 #x11BE #x0028 #x003A #x003C #x003D #x003B #x002A #x11BC #x116E #x1166 #x1175 #x1167 #x1161 #x1173 #x1102 #x1106 #x110B #x1100 #x110C #x1112 #x1109 #x110E #x1111 #x11BA #x1162 #x11AB #x1165 #x1103 #x1169 #x11AF #x11A8 #x1105 #x11B7 #x0025 #x005C #x002F #x203B))
(defconst hangul-input-K3-3-91-noshift-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-3-91-noshift-layout-codes))

(defconst hangul-input-K3-sun2014-layout-codes
  '(#x0021 #x0022 #x0023 #x0024 #x0025 #x0026 #x1110 #x0028 #x0029 #x002A #x002B #x002C #x002D #x002E #x1169 #x110F #x11C2 #x11BB #x11B8 #x116D #x1172 #x1163 #x1168 #x1174 #x116E #x003A #x1107 #x0032 #x003D #x0033 #x003F #x0040 #x11AE #x0000 #x0000 #x0000 #x0000 #x0000 #x002F #x0027 #x0038 #x0034 #x0035 #x0036 #x0031 #x0030 #x0039 #x003E #x11BD #x1164 #x11C0 #x003B #x0037 #x0000 #x11BE #x11BF #x003C #x11C1 #x005B #x005C #x005D #x005E #x005F #x0060 #x11BC #x116E #x1166 #x1175 #x1167 #x1161 #x1173 #x1102 #x1106 #x110B #x1100 #x110C #x1112 #x1109 #x110E #x1111 #x11BA #x1162 #x11AB #x1165 #x1103 #x1169 #x11AF #x11A8 #x1105 #x11B7 #x007B #x007C #x007D #x007E))
(defconst hangul-input-K3-sun2014-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-sun2014-layout-codes))

(defconst hangul-input-K3-Sin3-P2-layout-codes
  '((#x0021 #x0000) (#x002F #x0000) (#x0023 #x0000) (#x0024 #x0000) (#x0025 #x0000) (#x0026 #x0000) (#x1110 #x0000) (#x0028 #x0000) (#x0029 #x0000) (#x002A #x0000) (#x002B #x0000) (#x002C #x0000) (#x002D #x0000) (#x002E #x0000) (#x110F #x1169) (#x0030 #x0000) (#x0031 #x0000) (#x0032 #x0000) (#x0033 #x0000) (#x0034 #x0000) (#x0035 #x0000) (#x0036 #x0000) (#x0037 #x0000) (#x0038 #x0000) (#x0039 #x0000) (#x003A #x0000) (#x1107 #x0000) (#x003C #x0000) (#x003D #x0000) (#x003E #x0000) (#x003F #x0000) (#x0040 #x0000) (#x1172 #x11AA) (#x116E #x0000) (#x1166 #x11A9) (#x1175 #x11B6) (#x1162 #x11B2) (#x1161 #x11B5) (#x1173 #x0000) (#x25A1 #x0000) (#x0000 #x0000) (#x0027 #x0000) (#x0022 #x0000) (#x00B7 #x0000) (#x2026 #x0000) (#x2015 #x0000) (#x0000 #x0000) (#x003B #x0000) (#x1164 #x11B3) (#x1165 #x11B4) (#x1168 #x11AD) (#x1167 #x0000) (#x25CB #x0000) (#x1169 #x11AC) (#x1163 #x11B0) (#x116D #x11B9) (#x00D7 #x0000) (#x119E #x11B1) (#x005B #x0000) (#x005C #x0000) (#x005D #x0000) (#x005E #x0000) (#x005F #x0000) (#x0060 #x0000) (#x11BC #x0000) (#x11BE #x0000) (#x11A8 #x0000) (#x11C2 #x0000) (#x11B8 #x0000) (#x11C1 #x0000) (#x11AE #x0000) (#x1102 #x0000) (#x1106 #x1173) (#x110B #x0000) (#x1100 #x0000) (#x110C #x0000) (#x1112 #x0000) (#x1109 #x0000) (#x110E #x116E) (#x1111 #x119E) (#x11BA #x0000) (#x11C0 #x0000) (#x11AB #x0000) (#x11BF #x0000) (#x1103 #x0000) (#x11BD #x0000) (#x11AF #x0000) (#x11BB #x0000) (#x1105 #x0000) (#x11B7 #x0000) (#x007B #x0000) (#x007C #x0000) (#x007D #x0000) (#x007E #x0000)))
(defconst hangul-input-K3-Sin3-P2-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-Sin3-P2-layout-codes))

(defconst hangul-input-K3-Semoe-2018-layout-codes
  '(#x0021 #x0022 #x0023 #x0024 #x0025 #x0026 #x0027 #x0028 #x0029 #x002A #x002B #x002C #x002D #x1169 #x002F #x0030 #x0031 #x0032 #x0033 #x0034 #x0035 #x0036 #x0037 #x0038 #x0039 #x003A #x11BB #x003C #x003D #x003E #x003F #x0040 #x2190 #x00B0 #x300C #x2192 #x2661 #x25B3 #x25BD #x25A1 #x3008 #x0000 #x203B #x00B7 #x2026 #x2015 #x3009 #x003B #x2194 #x2606 #x2193 #x25CE #x25CB #x300D #x2191 #x300F #x00D7 #x300E #x005B #x005C #x005D #x005E #x005F #x0060 #x11BC #x116E #x1166 #x1175 #x11AF #x1161 #x1173 #x1112 #x1103 #x110B #x1100 #x110C #x1105 #x1109 #x1107 #x002E #x11BA #x1165 #x11AB #x1167 #x1102 #x1169 #x11B8 #x11A8 #x1106 #x11B7 #x007B #x007C #x007D #x007E))
(defconst hangul-input-K3-Semoe-2018-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-Semoe-2018-layout-codes))

(defconst hangul-input-K3-Sin3-extended-sign-layout-codes
  '((#x2160 #x2081 #x00B9) (#x0000 #x0000 #x0000) (#x2162 #x2083 #x00B3) (#x2163 #x2084 #x2074) (#x2164 #x2085 #x2075) (#x2166 #x2087 #x2077) (#x326B #x266A #x266C) (#x2168 #x2089 #x2079) (#x2169 #x2080 #x2070) (#x2167 #x2088 #x2078) (#x216B #x208A #x207A) (#x3001 #x3008 #x300A) (#x00B1 #x2642 #x2602) (#x3002 #x3009 #x300B) (#x326A #x203B #x2620) (#x00A7 #x2469 #x2473) (#x00B5 #x2460 #x246A) (#x33A1 #x2461 #x246B) (#x33A5 #x2462 #x246C) (#xFFE6 #x2463 #x246D) (#xFFE5 #x2464 #x246E) (#x2126 #x2465 #x246F) (#xFFE1 #x2466 #x2470) (#x20AC #x2467 #x2471) (#xFFE0 #x2468 #x2472) (#x00B4 #x21B3 #x2B0E) (#x3265 #x2198 #x21D8) (#x2264 #x2282 #x2284) (#x2260 #x2640 #x2603) (#x2265 #x2283 #x2285) (#x221A #x2937 #x2936) (#x2161 #x2082 #x00B2) (#x03B1 #x2200 #x212B) (#x03B2 #x2261 #x2245) (#x03C7 #x219B #x2297) (#x03B4 #x2206 #x2207) (#x03B5 #x2203 #x2204) (#x03C6 #x03D5 #x2205) (#x03B3 #x0393 #x222B) (#x03B7 #x2610 #x2611) (#x03B9 #x2229 #x221E) (#x25CC #x2228 #x2235) (#x03BA #x2227 #x2234) (#x03BB #x21B2 #x2B10) (#x03BC #x2287 #x228B) (#x03BD #x2286 #x228A) (#x03BF #x21B0 #x2B11) (#x03C0 #x21B1 #x2B0F) (#x03B8 #x2208 #x2209) (#x03C1 #x00AC #x2202) (#x03C3 #x2211 #x220F) (#x03C4 #x22A4 #x22A5) (#x03C5 #x222A #x221D) (#x22C5 #x2218 #x2219) (#x03C9 #x220B #x220C) (#x03BE #x21AE #x2295) (#x03C8 #x22A2 #x22A8) (#x03B6 #x219A #x2220) (#x3010 #x3014 #x2600) (#x2252 #x00B6 #x00A6) (#x3011 #x3015 #x2601) (#x2165 #x2086 #x2076) (#x216A #x208B #x207B) (#x2122 #x00A9 #x00AE) (#x25C7 #x25C8 #x25C6) (#x00F7 #x2030 #x2031) (#x00B0 #x260E #x2668) (#x25CB #x25C9 #x25CF) (#x25B3 #x2191 #x21D1) (#x00B7 #x25E6 #x2022) (#x2026 #x2015 #xFFE3) (#x3261 #x3003 #x2713) (#x3264 #x2103 #x2109) (#x3267 #x2018 #x201C) (#x3260 #x2019 #x201D) (#x3268 #x2199 #x21D9) (#x326D #x300D #x300F) (#x3266 #x300C #x300E) (#x3269 #x2196 #x21D6) (#x326C #x2197 #x21D7) (#x25C1 #x2190 #x21D0) (#x25B7 #x2192 #x21D2) (#x25A1 #x25A3 #x25A0) (#x02D0 #x2194 #x21D4) (#x3262 #x321C #x327E) (#x00D7 #x2715 #x2702) (#x25BD #x2193 #x21D3) (#x2032 #x2606 #x2605) (#x3263 #x2195 #x21D5) (#x2033 #x2661 #x2665) (#x0000 #x208D #x207D) (#x2223 #x2225 #x2226) (#x0000 #x208E #x207E) (#x223C #x2248 #x223D)))
(defconst hangul-input-K3-Sin3-extended-sign-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-Sin3-extended-sign-layout-codes))

(defconst hangul-input-K3-3-91-noshift-combination-table
  '(
    ((#x1100 #x1100) . #x1101)
    ((#x1100 #x110B) . #x1101)
    ((#x1100 #x110C) . #x110D)
    ((#x1103 #x1103) . #x1104)
    ((#x1103 #x1106) . #x1104)
    ((#x1106 #x1103) . #x1104)
    ((#x1107 #x1107) . #x1108)
    ((#x1107 #x110C) . #x1108)
    ((#x1109 #x1109) . #x110A)
    ((#x1109 #x1112) . #x110A)
    ((#x110B #x1100) . #x1101)
    ((#x110C #x1100) . #x110D)
    ((#x110C #x1107) . #x1108)
    ((#x110C #x110C) . #x110D)
    ((#x1112 #x1109) . #x110A)
    ((#x1161 #x116C) . #x116A)
    ((#x1162 #x116C) . #x116B)
    ((#x1165 #x1171) . #x116F)
    ((#x1166 #x116C) . #x1170)
    ((#x1166 #x1171) . #x1170)
    ((#x116C #x1161) . #x116A)
    ((#x116C #x1162) . #x116B)
    ((#x116C #x1165) . #x116F)
    ((#x116C #x1166) . #x1170)
    ((#x116C #x1167) . #x1168)
    ((#x116C #x1169) . #x1174)
    ((#x116C #x116E) . #x1171)
    ((#x116C #x1173) . #x1164)
    ((#x116C #x1175) . #x116C)
    ((#x1171 #x1165) . #x116F)
    ((#x1171 #x1166) . #x1170)
    ((#x1171 #x1175) . #x1171)
    ((#x1173 #x116C) . #x1164)
    ((#x1173 #x1175) . #x1174)
    ((#x1175 #x1171) . #x1171)
    ((#x1175 #x116C) . #x116C)
    ((#x1175 #x1173) . #x1174)
    ((#x11A8 #x11AA) . #x11B9)
    ((#x11A8 #x11AC) . #x11B9)
    ((#x11A8 #x11B1) . #x11B9)
    ((#x11A8 #x11B2) . #x11B9)
    ((#x11A8 #x11B3) . #x11B9)
    ((#x11A8 #x11B4) . #x11B9)
    ((#x11A8 #x11B5) . #x11B9)
    ((#x11A8 #x11B6) . #x11B9)
    ((#x11A8 #x11B9) . #x11B9)
    ((#x11A8 #x11BF) . #x11B9)
    ((#x11A8 #x11FF) . #x11B9)
    ((#x11AA #x11A8) . #x11B9)
    ((#x11AA #x11AB) . #x11AD)
    ((#x11AA #x11AF) . #x11C0)
    ((#x11AA #x11B7) . #x11BE)
    ((#x11AA #x11B8) . #x11BD)
    ((#x11AA #x11BA) . #x11C1)
    ((#x11AA #x11BB) . #x11B0)
    ((#x11AA #x11BC) . #x11AE)
    ((#x11AA #x11C2) . #x11A9)
    ((#x11AB #x11AA) . #x11AD)
    ((#x11AB #x11AC) . #x11AD)
    ((#x11AB #x11B1) . #x11AD)
    ((#x11AB #x11B2) . #x11AD)
    ((#x11AB #x11B3) . #x11AD)
    ((#x11AB #x11B4) . #x11AD)
    ((#x11AB #x11B5) . #x11AD)
    ((#x11AB #x11B6) . #x11AD)
    ((#x11AB #x11B9) . #x11AD)
    ((#x11AB #x11BF) . #x11AD)
    ((#x11AB #x11FF) . #x11AD)
    ((#x11AC #x11A8) . #x11B9)
    ((#x11AC #x11AB) . #x11AD)
    ((#x11AC #x11AF) . #x11C0)
    ((#x11AC #x11B7) . #x11BE)
    ((#x11AC #x11B8) . #x11BD)
    ((#x11AC #x11BA) . #x11C1)
    ((#x11AC #x11BB) . #x11B0)
    ((#x11AC #x11BC) . #x11AE)
    ((#x11AC #x11C2) . #x11A9)
    ((#x11AF #x11AA) . #x11C0)
    ((#x11AF #x11AC) . #x11C0)
    ((#x11AF #x11B1) . #x11C0)
    ((#x11AF #x11B2) . #x11C0)
    ((#x11AF #x11B3) . #x11C0)
    ((#x11AF #x11B4) . #x11C0)
    ((#x11AF #x11B5) . #x11C0)
    ((#x11AF #x11B6) . #x11C0)
    ((#x11AF #x11B9) . #x11C0)
    ((#x11AF #x11BF) . #x11C0)
    ((#x11AF #x11FF) . #x11C0)
    ((#x11B1 #x11A8) . #x11B9)
    ((#x11B1 #x11AB) . #x11AD)
    ((#x11B1 #x11AF) . #x11C0)
    ((#x11B1 #x11B7) . #x11BE)
    ((#x11B1 #x11B8) . #x11BD)
    ((#x11B1 #x11BA) . #x11C1)
    ((#x11B1 #x11BB) . #x11B0)
    ((#x11B1 #x11BC) . #x11AE)
    ((#x11B1 #x11C2) . #x11A9)
    ((#x11B2 #x11A8) . #x11B9)
    ((#x11B2 #x11AB) . #x11AD)
    ((#x11B2 #x11AF) . #x11C0)
    ((#x11B2 #x11B7) . #x11BE)
    ((#x11B2 #x11B8) . #x11BD)
    ((#x11B2 #x11BA) . #x11C1)
    ((#x11B2 #x11BB) . #x11B0)
    ((#x11B2 #x11BC) . #x11AE)
    ((#x11B2 #x11C2) . #x11A9)
    ((#x11B3 #x11A8) . #x11B9)
    ((#x11B3 #x11AB) . #x11AD)
    ((#x11B3 #x11AF) . #x11C0)
    ((#x11B3 #x11B7) . #x11BE)
    ((#x11B3 #x11B8) . #x11BD)
    ((#x11B3 #x11BA) . #x11C1)
    ((#x11B3 #x11BB) . #x11B0)
    ((#x11B3 #x11BC) . #x11AE)
    ((#x11B3 #x11C2) . #x11A9)
    ((#x11B4 #x11A8) . #x11B9)
    ((#x11B4 #x11AB) . #x11AD)
    ((#x11B4 #x11AF) . #x11C0)
    ((#x11B4 #x11B7) . #x11BE)
    ((#x11B4 #x11B8) . #x11BD)
    ((#x11B4 #x11BA) . #x11C1)
    ((#x11B4 #x11BB) . #x11B0)
    ((#x11B4 #x11BC) . #x11AE)
    ((#x11B4 #x11C2) . #x11A9)
    ((#x11B5 #x11A8) . #x11B9)
    ((#x11B5 #x11AB) . #x11AD)
    ((#x11B5 #x11AF) . #x11C0)
    ((#x11B5 #x11B7) . #x11BE)
    ((#x11B5 #x11B8) . #x11BD)
    ((#x11B5 #x11BA) . #x11C1)
    ((#x11B5 #x11BB) . #x11B0)
    ((#x11B5 #x11BC) . #x11AE)
    ((#x11B5 #x11C2) . #x11A9)
    ((#x11B6 #x11A8) . #x11B9)
    ((#x11B6 #x11AB) . #x11AD)
    ((#x11B6 #x11AF) . #x11C0)
    ((#x11B6 #x11B7) . #x11BE)
    ((#x11B6 #x11B8) . #x11BD)
    ((#x11B6 #x11BA) . #x11C1)
    ((#x11B6 #x11BB) . #x11B0)
    ((#x11B6 #x11BC) . #x11AE)
    ((#x11B6 #x11C2) . #x11A9)
    ((#x11B7 #x11AA) . #x11BE)
    ((#x11B7 #x11AC) . #x11BE)
    ((#x11B7 #x11B1) . #x11BE)
    ((#x11B7 #x11B2) . #x11BE)
    ((#x11B7 #x11B3) . #x11BE)
    ((#x11B7 #x11B4) . #x11BE)
    ((#x11B7 #x11B5) . #x11BE)
    ((#x11B7 #x11B6) . #x11BE)
    ((#x11B7 #x11B9) . #x11BE)
    ((#x11B7 #x11BF) . #x11BE)
    ((#x11B7 #x11FF) . #x11BE)
    ((#x11B8 #x11AA) . #x11BD)
    ((#x11B8 #x11AC) . #x11BD)
    ((#x11B8 #x11B1) . #x11BD)
    ((#x11B8 #x11B2) . #x11BD)
    ((#x11B8 #x11B3) . #x11BD)
    ((#x11B8 #x11B4) . #x11BD)
    ((#x11B8 #x11B5) . #x11BD)
    ((#x11B8 #x11B6) . #x11BD)
    ((#x11B8 #x11B9) . #x11BD)
    ((#x11B8 #x11BF) . #x11BD)
    ((#x11B8 #x11FF) . #x11BD)
    ((#x11B9 #x11A8) . #x11B9)
    ((#x11B9 #x11AB) . #x11AD)
    ((#x11B9 #x11AF) . #x11C0)
    ((#x11B9 #x11B7) . #x11BE)
    ((#x11B9 #x11B8) . #x11BD)
    ((#x11B9 #x11BA) . #x11C1)
    ((#x11B9 #x11BB) . #x11B0)
    ((#x11B9 #x11BC) . #x11AE)
    ((#x11B9 #x11C2) . #x11A9)
    ((#x11BA #x11AA) . #x11C1)
    ((#x11BA #x11AC) . #x11C1)
    ((#x11BA #x11B1) . #x11C1)
    ((#x11BA #x11B2) . #x11C1)
    ((#x11BA #x11B3) . #x11C1)
    ((#x11BA #x11B4) . #x11C1)
    ((#x11BA #x11B5) . #x11C1)
    ((#x11BA #x11B6) . #x11C1)
    ((#x11BA #x11B9) . #x11C1)
    ((#x11BA #x11BF) . #x11C1)
    ((#x11BA #x11FF) . #x11C1)
    ((#x11BB #x11AA) . #x11B0)
    ((#x11BB #x11AC) . #x11B0)
    ((#x11BB #x11B1) . #x11B0)
    ((#x11BB #x11B2) . #x11B0)
    ((#x11BB #x11B3) . #x11B0)
    ((#x11BB #x11B4) . #x11B0)
    ((#x11BB #x11B5) . #x11B0)
    ((#x11BB #x11B6) . #x11B0)
    ((#x11BB #x11B9) . #x11B0)
    ((#x11BB #x11BF) . #x11B0)
    ((#x11BB #x11FF) . #x11B0)
    ((#x11BC #x11AA) . #x11AE)
    ((#x11BC #x11AC) . #x11AE)
    ((#x11BC #x11B1) . #x11AE)
    ((#x11BC #x11B2) . #x11AE)
    ((#x11BC #x11B3) . #x11AE)
    ((#x11BC #x11B4) . #x11AE)
    ((#x11BC #x11B5) . #x11AE)
    ((#x11BC #x11B6) . #x11AE)
    ((#x11BC #x11B9) . #x11AE)
    ((#x11BC #x11BF) . #x11AE)
    ((#x11BC #x11FF) . #x11AE)
    ((#x11BF #x11A8) . #x11B9)
    ((#x11BF #x11AB) . #x11AD)
    ((#x11BF #x11AF) . #x11C0)
    ((#x11BF #x11B7) . #x11BE)
    ((#x11BF #x11B8) . #x11BD)
    ((#x11BF #x11BA) . #x11C1)
    ((#x11BF #x11BB) . #x11B0)
    ((#x11BF #x11BC) . #x11AE)
    ((#x11BF #x11C2) . #x11A9)
    ((#x11C2 #x11AA) . #x11A9)
    ((#x11C2 #x11AC) . #x11A9)
    ((#x11C2 #x11B1) . #x11A9)
    ((#x11C2 #x11B2) . #x11A9)
    ((#x11C2 #x11B3) . #x11A9)
    ((#x11C2 #x11B4) . #x11A9)
    ((#x11C2 #x11B5) . #x11A9)
    ((#x11C2 #x11B6) . #x11A9)
    ((#x11C2 #x11B9) . #x11A9)
    ((#x11C2 #x11BF) . #x11A9)
    ((#x11C2 #x11FF) . #x11A9)
    ((#x11FF #x1161) . #x11B1)
    ((#x11FF #x1162) . #x11B6)
    ((#x11FF #x1163) . #x11B3)
    ((#x11FF #x1165) . #x11B9)
    ((#x11FF #x1166) . #x11BF)
    ((#x11FF #x1167) . #x11AC)
    ((#x11FF #x1169) . #x11AA)
    ((#x11FF #x116D) . #x11B5)
    ((#x11FF #x1172) . #x11B4)
    ((#x11FF #x1175) . #x11B2)
    ((#x11FF #x11A8) . #x11B9)
    ((#x11FF #x11AB) . #x11AD)
    ((#x11FF #x11AF) . #x11C0)
    ((#x11FF #x11B7) . #x11BE)
    ((#x11FF #x11B8) . #x11BD)
    ((#x11FF #x11BA) . #x11C1)
    ((#x11FF #x11BB) . #x11B0)
    ((#x11FF #x11BC) . #x11AE)
    ((#x11FF #x11C2) . #x11A9)
  ))
(defconst hangul-input-K3-Anmatae-combination-table
  '(
    ((#x1161 #x1169 #x1175) . #x116B)
    ((#x1165 #x116E #x1175) . #x1170)
    ((#x11AE #x11AF #x11C2) . #x11B4)
    ((#x11AF #x11B8 #x11C2) . #x11B5)
    ((#x1100 #x1103) . #x1104)
    ((#x1100 #x110B) . #x1101)
    ((#x1100 #x1112) . #x110F)
    ((#x1102 #x1109) . #x110A)
    ((#x1103 #x110C) . #x110D)
    ((#x1103 #x1112) . #x1110)
    ((#x1107 #x110C) . #x1108)
    ((#x1107 #x1112) . #x1111)
    ((#x110C #x1112) . #x110E)
    ((#x1161 #x1175) . #x1162)
    ((#x1163 #x1175) . #x1164)
    ((#x1165 #x116E) . #x116F)
    ((#x1165 #x1175) . #x1166)
    ((#x1166 #x116E) . #x1170)
    ((#x1167 #x1175) . #x1168)
    ((#x116A #x1175) . #x116B)
    ((#x116F #x1175) . #x1170)
    ((#x11A8 #x11BC) . #x11A9)
    ((#x11A8 #x11C2) . #x11BF)
    ((#x11AB #x11BA) . #x11BB)
    ((#x11AE #x11AF) . #x11ce)
    ((#x11AE #x11C2) . #x11C0)
    ((#x11B2 #x11C2) . #x11B5)
    ((#x11AE #x11B6) . #x11B4)
    ((#x11B6 #x11B8) . #x11B5)
    ((#x11B8 #x11C2) . #x11C1)
    ((#x11BD #x11C2) . #x11BE)
    ((#x11C2 #x11CE) . #x11B4)
  ))
(defconst hangul-input-K3-Semoe-2018-combination-table
  '(
    ((#x1161 #x1169 #x1175) . #x116B)
    ((#x11A8 #x11BB #x11b7) . #x11AA)
    ((#x11AF #x11B8 #x11BB) . #x11C0)
    ((#x11AF #x11BA #x11BB) . #x11A9)
    ((#x11B8 #x11BA #x11BB) . #x11B1)
    ((#x1100 #x110B) . #x1101)
    ((#x1103 #x110B) . #x1104)
    ((#x1107 #x110B) . #x1108)
    ((#x1109 #x110B) . #x110A)
    ((#x110B #x110C) . #x110D)
    ((#x1100 #x1112) . #x110F)
    ((#x1103 #x1112) . #x1110)
    ((#x1107 #x1112) . #x1111)
    ((#x110C #x1112) . #x110E)
    ((#x1161 #x1175) . #x1162)
    ((#x1161 #x1165) . #x116D)
    ((#x1161 #x1165) . #x116D)
    ((#x1166 #x1175) . #x1171)
    ((#x1169 #x1175) . #x116C)
    ((#x1166 #x1169) . #x1168)
    ((#x1165 #x1169) . #x116F)
    ((#x1169 #x1169) . #x116D)
    ((#x1169 #x116E) . #x1172)
    ((#x1169 #x1173) . #x1163)
    ((#x116A #x1175) . #x116B)
    ((#x1167 #x1169) . #x1164)
    ((#x116F #x1175) . #x1170)
    ((#x11AB #x11AB) . #x11AD)
    ((#x11AB #x11AF) . #x11AC)
    ((#x11AB #x11B7) . #x11C0)
    ((#x11AF #x11BC) . #x11A8)
    ((#x11A8 #x11B7) . #x11B0)
    ((#x11A8 #x11BB) . #x11BF)
    ((#x11AB #x11BB) . #x11C2)
    ((#x11AF #x11BB) . #x11BD)
    ((#x11B7 #x11BB) . #x11AE)
    ((#x11B8 #x11BB) . #x11C1)
    ((#x11BA #x11BB) . #x11BE)
    ((#x11BB #x11BC) . #x11B6)
    ((#x11A8 #x11BC) . #x11A9)
    ((#x11AB #x11BC) . #x11AD)
    ((#x11B7 #x11BC) . #x11B4)
    ((#x11B8 #x11BC) . #x11B5)
    ((#x11BA #x11BC) . #x11BB)
    ((#x11BB #x11BC) . #x11B6)
    ((#x11A8 #x11C2) . #x11BF)
    ((#x11AE #x11C2) . #x11C0)
    ((#x11B8 #x11C2) . #x11C1)
  ))
(defconst hangul-input-K2-GimJunseong-typewriter-layout-codes
  '(#x0000 #x003A #x0033 #x0034 #x0035 #x0037 #x116C #x0039 #x0028 #x0038 #x002B #x116E #x1170 #x1172 #x1171 #x116F #x0000 #x0022 #x0040 #x0027 #x0025 #x002E #x002C #x116A #x116B #x003F #x1168 #x007E #x003D #x002F #x005F #x0032 #x0041 #x0042 #x0043 #x0044 #x0045 #x0046 #x0047 #x0048 #x0049 #x004A #x004B #x004C #x004D #x004E #x004F #x0050 #x0051 #x0052 #x0053 #x0054 #x0055 #x0056 #x0057 #x0058 #x0059 #x005A #x1164 #x005C #x0000 #x0036 #x0029 #x0060 #x1105 #x110C #x110F #x1102 #x1107 #x1100 #x1112 #x1163 #x1175 #x1161 #x1165 #x1167 #x1169 #x116D #x1166 #x1162 #x00B0 #x1109 #x1103 #x110B #x1173 #x110E #x1106 #x1110 #x1174 #x1111 #x002D #x007C #x0000 #x0000))
(defconst hangul-input-K2-GimJunseong-typewriter-layout
  (hangul-input--make-keymap #x21 hangul-input-K2-GimJunseong-typewriter-layout-codes))

(defconst hangul-input-K2-HGS-1952-teletypewriter-layout-codes
  '(#x0021 #x0022 #x0023 #x0024 #x0025 #x0026 #x0027 #x0028 #x0029 #x002A #x002B #x002C #x002D #x002E #x002F #x0030 #x0031 #x0032 #x0033 #x0034 #x0035 #x0036 #x0037 #x0038 #x0039 #x003A #x003B #x003C #x003D #x003E #x003F #x0040 #x002D #x003F #x003A #x0024 #x0033 #x0021 #x0026 #x23F9 #x0038 #x0022 #x0028 #x0029 #x002E #x002C #x0039 #x0030 #x0031 #x0034 #x237E #x0035 #x0037 #x003B #x0032 #x002F #x0036 #x3003 #x005B #x005C #x005D #x005E #x005F #x0060 #x1100 #x116D #x1111 #x1109 #x1106 #x1102 #x110B #x1169 #x116E #x1161 #x1165 #x1175 #x1173 #x1172 #x1162 #x1166 #x1107 #x110C #x1105 #x1112 #x1167 #x1110 #x1103 #x110E #x1163 #x110F #x007B #x007C #x007D #x007E))
(defconst hangul-input-K2-HGS-1952-teletypewriter-layout
  (hangul-input--make-keymap #x21 hangul-input-K2-HGS-1952-teletypewriter-layout-codes))

(defconst hangul-input-K2-Jang-1953-teletypewriter-layout-codes
  '(#x0021 #x0022 #x0023 #x0024 #x0025 #x0026 #x0027 #x0028 #x0029 #x002A #x002B #x002C #x002D #x002E #x002F #x0030 #x0031 #x0032 #x0033 #x0034 #x0035 #x0036 #x0037 #x0038 #x0039 #x003A #x003B #x003C #x003D #x003E #x003F #x0040 #x002D #x003F #x003A #x271C #x0033 #x0025 #x0022 #x0021 #x0038 #x237E #x0028 #x0029 #x002E #x002C #x0039 #x0030 #x0031 #x0034 #x0027 #x0035 #x0037 #x003D #x0032 #x002F #x0036 #x002B #x005B #x005C #x005D #x005E #x005F #x0060 #x1112 #x1111 #x110E #x1100 #x1109 #x1102 #x110B #x1173 #x1169 #x1161 #x1175 #x1165 #x116D #x1172 #x1163 #x1166 #x1110 #x1103 #x1105 #x1106 #x116E #x1107 #x110C #x110F #x1167 #x1162 #x007B #x007C #x007D #x007E))
(defconst hangul-input-K2-Jang-1953-teletypewriter-layout
  (hangul-input--make-keymap #x21 hangul-input-K2-Jang-1953-teletypewriter-layout-codes))

(defconst hangul-input-K2-Bag-Song-1968-layout-codes
  '(#x0021 #x0022 #x0023 #x0024 #x0025 #x0026 #x0027 #x0028 #x0029 #x002A #x002B #x002C #x002D #x002E #x002F #x0030 #x0031 #x0032 #x0033 #x0034 #x0035 #x0036 #x0037 #x0038 #x0039 #x003A #x003B #x003C #x003D #x003E #x003F #x0040 #x1104 #x1163 #x1112 #x110B #x1108 #x1102 #x1105 #x1169 #x1168 #x1173 #x1161 #x1175 #x1172 #x116D #x1165 #x1164 #x110E #x110A #x1101 #x1106 #x116E #x1110 #x110D #x1111 #x1167 #x110F #x005B #x005C #x005D #x005E #x005F #x0060 #x1103 #x1163 #x1112 #x110B #x1107 #x1102 #x1105 #x1169 #x1166 #x1173 #x1161 #x1175 #x1172 #x116D #x1165 #x1162 #x110E #x1109 #x1100 #x1106 #x116E #x1110 #x110C #x1111 #x1167 #x110F #x007B #x007C #x007D #x007E))
(defconst hangul-input-K2-Bag-Song-1968-layout
  (hangul-input--make-keymap #x21 hangul-input-K2-Bag-Song-1968-layout-codes))

(defconst hangul-input-K2-Gaon-KSX5002-layout-codes
  '(#x0021 #x0022 #x0023 #x0024 #x0025 #x0026 #x0027 #x0028 #x0029 #x002A #x002B #x002C #x002D #x002E #x002F #x0030 #x0031 #x0032 #x0033 #x0034 #x0035 #x0036 #x0037 #x0038 #x0039 #x003A #x003B #x003C #x003D #x003E #x003F #x0040 #x0041 #x0042 #x0043 #x0044 #x0045 #x0046 #x0047 #x0048 #x0049 #x004A #x004B #x004C #x004D #x004E #x004F #x0050 #x0051 #x0052 #x0053 #x0054 #x0055 #x0056 #x0057 #x0058 #x0059 #x005A #x005B #x005C #x005D #x005E #x005F #x0060 #x1106 #x1172 #x110E #x110B #x1103 #x1105 #x1112 #x1169 #x1163 #x1165 #x1161 #x1175 #x1173 #x116E #x1162 #x1166 #x1107 #x1100 #x1102 #x1109 #x1167 #x1111 #x110C #x1110 #x116D #x110F #x007B #x007C #x007D #x007E))
(defconst hangul-input-K2-Gaon-KSX5002-layout
  (hangul-input--make-keymap #x21 hangul-input-K2-Gaon-KSX5002-layout-codes))

(defconst hangul-input-K4-1969-Typewriter-layout-codes
  '(#x0021 #x11AE #xFFE6 #x0024 #x0025 #x003A #x11B8 #x0028 #x0029 #x0027 #x002B #x3161 #x002D #x11BA #x11BB #x0030 #x0031 #x0032 #x0033 #x0034 #x0035 #x0036 #x0037 #x0038 #x0039 #x3156 #x3154 #x002C #x003D #x11B9 #x11AD #x0022 #x110F #x3160 #x11BE #x110E #x1104 #x1111 #x002F #x315B #x1163 #x3155 #x3151 #x3150 #x002E #x1172 #x1162 #x003F #x1108 #x1101 #x1110 #x110A #x1167 #x11C1 #x110D #x11C0 #x116D #x11C2 #x11A8 #x0000 #x0000 #x005F #x00D7 #x0000 #x1106 #x315C #x11BC #x110B #x1103 #x1105 #x1112 #x3157 #x1161 #x3153 #x314F #x3163 #x1173 #x116E #x1175 #x1166 #x1107 #x1100 #x1102 #x1109 #x1165 #x11AF #x110C #x11AB #x1169 #x11B7 #x11BD #x0000 #x0000 #x0000))
(defconst hangul-input-K4-1969-Typewriter-layout
  (hangul-input--make-keymap #x21 hangul-input-K4-1969-Typewriter-layout-codes))

(defconst hangul-input-K3-Oesol-Typewriter-layout-codes
  '(#x0021 #x00B0 #xFFE6 #x0024 #x0025 #x003A #x116E #x0028 #x0029 #x0027 #x002B #x002C #x002D #x002E #x1169 #x0030 #x0031 #x0032 #x0033 #x0034 #x0035 #x0036 #x0037 #x0038 #x0039 #x11AC #x3162 #x002F #x003D #x003F #x0040 #x0022 #x11B7 #x11AA #x11BE #x11BC #x11AE #x11AF #x11C2 #x11AD #x11B0 #x11B9 #x11BB #x11A9 #x11B2 #x11B3 #x11B4 #x11B5 #x11B8 #x11A8 #x11AB #x11BA #x11B1 #x11C1 #x11BD #x11C0 #x11B6 #x110F #x3156 #x0000 #x0000 #x005F #x00D7 #x0060 #x1106 #x3160 #x110E #x110B #x1103 #x1105 #x1112 #x3157 #x3151 #x3153 #x314F #x3163 #x3161 #x315C #x3150 #x3154 #x1107 #x1100 #x1102 #x1109 #x3155 #x1111 #x110C #x1110 #x315B #x110F #x3152 #x0000 #x0000 #x007E))
(defconst hangul-input-K3-Oesol-Typewriter-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-Oesol-Typewriter-layout-codes))

(defconst hangul-input-K4-1985-Typewriter-layout-codes
  '(#x0021 #x11BB #xFFE6 #x0024 #x0025 #x003A #x1174 #x0029 #x002D #x0028 #x11B5 #x002C #x00D7 #x116E #x1169 #x0030 #x0031 #x0032 #x0033 #x0034 #x0035 #x0036 #x0037 #x0038 #x0039 #x11AD #x1168 #x11B9 #x002B #x002E #x003F #x0022 #x11B7 #x1172 #x11BE #x11BC #x11AE #x11AF #x11C2 #x1169 #x1163 #x1165 #x1161 #x1175 #x1173 #x116E #x1162 #x1166 #x11B8 #x11A8 #x11AB #x11BA #x1167 #x11C1 #x11BD #x11C0 #x116D #x110F #x1164 #x0000 #x0000 #x002F #x11A9 #x0060 #x1106 #x3160 #x110E #x110B #x1103 #x1105 #x1112 #x3157 #x3151 #x3153 #x314F #x3163 #x3161 #x315C #x3150 #x3154 #x1107 #x1100 #x1102 #x1109 #x3155 #x1111 #x110C #x1110 #x315B #x110F #x11B0 #x0000 #x0000 #x007E))
(defconst hangul-input-K4-1985-Typewriter-layout
  (hangul-input--make-keymap #x21 hangul-input-K4-1985-Typewriter-layout-codes))

(defconst hangul-input-K3-Gong-Munjang-layout-codes
  '(#x11BE #x0021 #x11C1 #x11BD #x3152 #x00B7 #x3162 #x004B #x004D #x002F #x004C #x002C #x3156 #x002E #x1169 #x3151 #x11AD #x11C2 #x11BB #x11B9 #x3150 #x3155 #x1111 #x1110 #x110F #x0034 #x1107 #x003C #x3160 #x003E #x0023 #x11AE #x11B2 #x300D #x002A #x11B0 #x11A9 #x0022 #x003D #x0030 #x0037 #x0031 #x0032 #x0033 #x0029 #x0028 #x0038 #x0039 #x11AA #x003F #x11B6 #x00D7 #x0036 #x300C #x11B1 #x11AC #x0035 #x11BF #x116E #x0000 #x0000 #x003A #x0047 #x0000 #x11BC #x315C #x3154 #x11AB #x11A8 #x314F #x3161 #x1102 #x1106 #x110B #x1103 #x110C #x1112 #x1109 #x110E #x315B #x11C0 #x3163 #x11AF #x3153 #x1100 #x3157 #x11B7 #x11BA #x1105 #x11B8 #x002D #x0000 #x0000 #x0000))
(defconst hangul-input-K3-Gong-Munjang-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-Gong-Munjang-layout-codes))

(defconst hangul-input-K3-87-layout-codes
  '(#x11BF #x201D #x11AC #x11B1 #x11B4 #x0037 #x1110 #x0039 #x002F #x0038 #x002B #x002C #x300C #x002E #x1169 #x0029 #x11B8 #x11BB #x116D #x1168 #x1172 #x1163 #x0028 #x1174 #x116E #x201C #x1107 #x002C #x300D #x002E #x00B7 #x11BD #x11AE #x11B2 #x203B #x1164 #x11B8 #x11A9 #x11B0 #x0022 #x0035 #x0031 #x0032 #x0033 #x0030 #x002D #x0036 #x003C #x11C1 #x11C2 #x11AD #x11B6 #x0034 #x0021 #x11C0 #x11B9 #x0027 #x11BE #x110F #x003A #x003F #x11B5 #x0025 #x11B3 #x11BC #x116E #x1166 #x1162 #x1167 #x1161 #x1173 #x1102 #x1106 #x110B #x1103 #x110C #x1112 #x1109 #x110E #x1111 #x11BA #x1175 #x11AB #x1165 #x1100 #x1169 #x11AF #x11A8 #x1105 #x11B7 #x003E #x003B #x005C #x11AA))
(defconst hangul-input-K3-87-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-87-layout-codes))

(defconst hangul-input-K3-87-extended-layout-codes
  '(((#x11B5) (#x0000)) ((#x2193) (#x0000)) ((#x0023) (#x0000)) ((#x0024) (#x0000)) ((#x00A9) (#x0000)) ((#x2122) (#x0000)) ((#x2019) (#x0000)) ((#x25B2) (#x0000)) ((#x00B0) (#x0000)) ((#x002A) (#x0000)) ((#x003D) (#x0000)) ((#x2192) (#x0000)) ((#x2610) (#x0000)) ((#x2190) (#x0000)) ((#x25FE) (#x0000)) ((#x2070) (#x0000)) ((#x00B9) (#x0000)) ((#x00B2) (#x0000)) ((#x00B3) (#x0000)) ((#x2074) (#x0000)) ((#x2075) (#x0000)) ((#x2076) (#x0000)) ((#x2077) (#x0000)) ((#x2078) (#x0000)) ((#x2079) (#x0000)) ((#x2191) (#x0000)) ((#x2018) (#x0000)) ((#x2198) (#x0000)) ((#x2713) (#x0000)) ((#x2015) (#x0000)) ((#x00B1) (#x0000)) ((#x0040) (#x0000)) ((#x0041) (#x0000)) ((#x0042) (#x0000)) ((#x0043) (#x0000)) ((#x0044) (#x0000)) ((#x0045) (#x0000)) ((#x0046) (#x0000)) ((#x0047) (#x0000)) ((#x0048) (#x0000)) ((#x0049) (#x0000)) ((#x004A) (#x0000)) ((#x004B) (#x0000)) ((#x004C) (#x0000)) ((#x004D) (#x0000)) ((#x004E) (#x0000)) ((#x004F) (#x0000)) ((#x0050) (#x0000)) ((#x0051) (#x0000)) ((#x0052) (#x0000)) ((#x0053) (#x0000)) ((#x0054) (#x0000)) ((#x0055) (#x0000)) ((#x0056) (#x0000)) ((#x0057) (#x0000)) ((#x0058) (#x0000)) ((#x0059) (#x0000)) ((#x005A) (#x0000)) ((#x005B) (#x0000)) ((#x005C) (#x0000)) ((#x005D) (#x0000)) ((#x00AE) (#x0000)) ((#x007E) (#x0000)) ((#x11B3) (#x0000)) ((#x0061) (#x0000)) ((#x0062) (#x0000)) ((#x0063) (#x0000)) ((#x0064) (#x0000)) ((#x0065) (#x0000)) ((#x0066) (#x0000)) ((#x0067) (#x0000)) ((#x0068) (#x0000)) ((#x0069) (#x0000)) ((#x006A) (#x0000)) ((#x006B) (#x0000)) ((#x006C) (#x0000)) ((#x006D) (#x0000)) ((#x006E) (#x0000)) ((#x006F) (#x0000)) ((#x0070) (#x0000)) ((#x0071) (#x0000)) ((#x0072) (#x0000)) ((#x0073) (#x0000)) ((#x0074) (#x0000)) ((#x0075) (#x0000)) ((#x0076) (#x0000)) ((#x0077) (#x0000)) ((#x0078) (#x0000)) ((#x0079) (#x0000)) ((#x007A) (#x0000)) ((#x007B) (#x0000)) ((#x007C) (#x0000)) ((#x007D) (#x0000)) ((#x11AA) (#x0000))))
(defconst hangul-input-K3-87-extended-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-87-extended-layout-codes))

(defconst hangul-input-K3-89-layout-codes
  '(#x11C2 #x0023 #x11BF #x11B5 #x11B4 #x0037 #x1110 #x0039 #x0025 #x0038 #x002B #x002C #x002A #x002E #x1169 #x0029 #x11B8 #x11BB #x116D #x1168 #x1172 #x1163 #x0028 #x1174 #x116E #x003A #x1107 #x002C #x003D #x002E #x0021 #x11BD #x11AE #x003F #x11B1 #x11B0 #x11AC #x11A9 #x11AA #x0022 #x0035 #x0031 #x0032 #x0033 #x0030 #x002D #x0036 #x007E #x11C1 #x11B6 #x11AD #x11B3 #x0034 #x11B2 #x11C0 #x11B9 #x0027 #x11BE #x110F #x005C #x003B #x1164 #x002F #x005B #x11BC #x116E #x1166 #x1175 #x1167 #x1161 #x1173 #x1102 #x1106 #x110B #x1100 #x110C #x1112 #x1109 #x110E #x1111 #x11BA #x1162 #x11AB #x1165 #x1103 #x1169 #x11AF #x11A8 #x1105 #x11B7 #x007B #x0040 #x007D #x005D))
(defconst hangul-input-K3-89-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-89-layout-codes))

(defconst hangul-input-K3-891-layout-codes
  '(#x11BD #x00B7 #x11BF #x11B5 #x11B4 #x201C #x1110 #x2018 #x2019 #x201D #x002B #x002C #x0029 #x002E #x1169 #x110F #x11C2 #x11BB #x11B8 #x116D #x1172 #x1163 #x1168 #x1174 #x116E #x0034 #x1107 #x002C #x003A #x002E #x0021 #x203B #x11AE #x003F #x11B1 #x11B0 #x11AC #x11A9 #x11AA #x0030 #x0037 #x0031 #x0032 #x0033 #x0022 #x002D #x0038 #x0039 #x11C1 #x11B6 #x11AD #x11B3 #x0036 #x11B2 #x11C0 #x11B9 #x0035 #x11BE #x0028 #x003E #x003C #x2170 #x007E #x1164 #x11BC #x116E #x1166 #x1175 #x1167 #x1161 #x1173 #x1102 #x1106 #x110B #x1100 #x110C #x1112 #x1109 #x110E #x1111 #x11BA #x1162 #x11AB #x1165 #x1103 #x1169 #x11AF #x11A8 #x1105 #x11B7 #x0025 #x005C #x002F #x0000))
(defconst hangul-input-K3-891-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-891-layout-codes))

(defconst hangul-input-K3-891-extended-layout-codes
  '(((#xFFE5) (#x0000)) ((#x2193) (#x0000)) ((#x0023) (#x0000)) ((#x0024) (#x0000)) ((#x00B1) (#x0000)) ((#x2026) (#x0000)) ((#x110A) (#x0000)) ((#x25B2) (#x0000)) ((#x00B0) (#x0000)) ((#x002A) (#x0000)) ((#x003D) (#x0000)) ((#x1101) (#x0000)) ((#x2610) (#x0000)) ((#x110D) (#x0000)) ((#x1108) (#x0000)) ((#x2122) (#x0000)) ((#x00B9) (#x0000)) ((#x00B2) (#x0000)) ((#xACF5) (#x0000)) ((#xACF5) (#x0000)) ((#x327E) (#x0000)) ((#x2076) (#x0000)) ((#x2015) (#x0000)) ((#x00AE) (#x0000)) ((#x00A9) (#x0000)) ((#x2191) (#x0000)) ((#x1104) (#x0000)) ((#x2198) (#x0000)) ((#x2713) (#x0000)) ((#x2190) (#x0000)) ((#x25FE) (#x0000)) ((#x0040) (#x0000)) ((#x0041) (#x0000)) ((#x0042) (#x0000)) ((#x0043) (#x0000)) ((#x0044) (#x0000)) ((#x0045) (#x0000)) ((#x0046) (#x0000)) ((#x0047) (#x0000)) ((#x0048) (#x0000)) ((#x0049) (#x0000)) ((#x004A) (#x0000)) ((#x004B) (#x0000)) ((#x004C) (#x0000)) ((#x004D) (#x0000)) ((#x004E) (#x0000)) ((#x004F) (#x0000)) ((#x0050) (#x0000)) ((#x0051) (#x0000)) ((#x0052) (#x0000)) ((#x0053) (#x0000)) ((#x0054) (#x0000)) ((#x0055) (#x0000)) ((#x0056) (#x0000)) ((#x0057) (#x0000)) ((#x0058) (#x0000)) ((#x0059) (#x0000)) ((#x005A) (#x0000)) ((#x005B) (#x0000)) ((#x005C) (#x0000)) ((#x005D) (#x0000)) ((#x0000) (#x0000)) ((#x25A1) (#x0000)) ((#x0000) (#x0000)) ((#x0061) (#x0000)) ((#x0062) (#x0000)) ((#x0063) (#x0000)) ((#x0064) (#x0000)) ((#x0065) (#x0000)) ((#x0066) (#x0000)) ((#x0067) (#x0000)) ((#x0068) (#x0000)) ((#x0069) (#x0000)) ((#x006A) (#x0000)) ((#x006B) (#x0000)) ((#x006C) (#x0000)) ((#x006D) (#x0000)) ((#x006E) (#x0000)) ((#x006F) (#x0000)) ((#x0070) (#x0000)) ((#x0071) (#x0000)) ((#x0072) (#x0000)) ((#x0073) (#x0000)) ((#x0074) (#x0000)) ((#x0075) (#x0000)) ((#x0076) (#x0000)) ((#x0077) (#x0000)) ((#x0078) (#x0000)) ((#x0079) (#x0000)) ((#x007A) (#x0000)) ((#x300C) (#x0000)) ((#x007C) (#x0000)) ((#x300D) (#x0000)) ((#x003B) (#x0000))))
(defconst hangul-input-K3-891-extended-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-891-extended-layout-codes))

(defconst hangul-input-K3-95-proposal-layout-codes
  '(#x11A9 #x0022 #x11BD #x11B5 #x11B4 #x0026 #x1110 #x0028 #x0029 #x002A #x002B #x002C #x002D #x002E #x1169 #x110F #x11C2 #x11BB #x11B8 #x116D #x1172 #x1163 #x1168 #x1174 #x116E #x003A #x1107 #x0032 #x003D #x0033 #x003F #x11B0 #x11AE #x0021 #x11BF #x11B2 #x11AC #x11B1 #x1164 #x0027 #x0038 #x0034 #x0035 #x0036 #x0031 #x0030 #x0039 #x003E #x11C1 #x11B6 #x11AD #x11B3 #x0037 #x11AA #x11C0 #x11B9 #x003C #x11BE #x005B #x003B #x005D #x005E #x005F #x0060 #x11BC #x116E #x1166 #x1175 #x1167 #x1161 #x1173 #x1102 #x1106 #x110B #x1100 #x110C #x1112 #x1109 #x110E #x1111 #x11BA #x1162 #x11AB #x1165 #x1103 #x1169 #x11AF #x11A8 #x1105 #x11B7 #x007B #x00B7 #x007D #x007E))
(defconst hangul-input-K3-95-proposal-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-95-proposal-layout-codes))

(defconst hangul-input-K3-95-extended-layout-codes
  '(((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x2026) (#x0000)) ((#x00F7) (#x0000)) ((#x00B7) (#x0000)) ((#x0000) (#x0000)) ((#x300B) (#x0000)) ((#xF8FF) (#x0000)) ((#x0040) (#x0000)) ((#x0023) (#x0000)) ((#x0024) (#x0000)) ((#x0025) (#x0000)) ((#x005E) (#x0000)) ((#x26AB) (#x0000)) ((#x203B) (#x0000)) ((#x300A) (#x0000)) ((#x0000) (#x0000)) ((#x1108) (#x0000)) ((#x0000) (#x0000)) ((#x2260) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x201C) (#x0000)) ((#x003A) (#x0000)) ((#x201D) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x007E) (#x0000)) ((#x11BC) (#x0000)) ((#x116E) (#x0000)) ((#x1166) (#x0000)) ((#x1175) (#x0000)) ((#x1167) (#x0000)) ((#x1161) (#x0000)) ((#x1173) (#x0000)) ((#x1102) (#x0000)) ((#x1106) (#x0000)) ((#x110B) (#x0000)) ((#x1101) (#x0000)) ((#x110D) (#x0000)) ((#x1112) (#x0000)) ((#x110A) (#x0000)) ((#x2018) (#x0000)) ((#x2019) (#x0000)) ((#x11BA) (#x0000)) ((#x1162) (#x0000)) ((#x11AB) (#x0000)) ((#x1165) (#x0000)) ((#x1104) (#x0000)) ((#x1169) (#x0000)) ((#x11AF) (#x0000)) ((#x11A8) (#x0000)) ((#x1105) (#x0000)) ((#x11B7) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000)) ((#x0000) (#x0000))))
(defconst hangul-input-K3-95-extended-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-95-extended-layout-codes))

(defconst hangul-input-K3-sun1990-layout-codes
  '(#x0021 #x0022 #x0023 #x0024 #x0025 #x0026 #x1110 #x0028 #x0029 #x002A #x002B #x002C #x11BD #x002E #x11AE #x1164 #x11C2 #x11BB #x11B8 #x116D #x1172 #x1163 #x1168 #x1174 #x110F #x003A #x1107 #x0032 #x11BE #x0033 #x003F #x0040 #x11BC #x0021 #x005C #x005D #x1167 #x1161 #x002F #x0027 #x0038 #x0034 #x0035 #x0036 #x0031 #x0030 #x0039 #x003E #x11BA #x1162 #x005B #x003B #x0037 #x1169 #x11AF #x003D #x003C #x002D #x11C0 #x11BF #x11C1 #x005E #x005F #x0060 #x11BC #x116E #x1166 #x1175 #x1167 #x1161 #x1173 #x1102 #x1106 #x110B #x1100 #x110C #x1112 #x1109 #x110E #x1111 #x11BA #x1162 #x11AB #x1165 #x1103 #x1169 #x11AF #x11A8 #x1105 #x11B7 #x007B #x007C #x007D #x007E))
(defconst hangul-input-K3-sun1990-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-sun1990-layout-codes))

(defconst hangul-input-K3-Gaon38A-layout-codes
  '(#x0021 #x0022 #x0023 #x0024 #x0025 #x0026 #x0027 #x0028 #x0029 #x002A #x002B #x002C #x002D #x002E #x1110 #x110F #x11BF #x11BE #x11C1 #x116D #x1172 #x1163 #x11C0 #x11BD #x11AE #x003A #x1107 #x003C #x003D #x003E #x003F #x0040 #x0000 #x2019 #x0000 #x20A9 #x0033 #x002E #x002F #x0000 #x0038 #x0000 #x0000 #x003B #x0000 #x0000 #x0039 #x0030 #x0031 #x0034 #x203B #x0035 #x0037 #x2018 #x0032 #x0000 #x0036 #x0000 #x005B #x005C #x005D #x005E #x005F #x0060 #x11BC #x116E #x11A8 #x1175 #x11AF #x1161 #x1173 #x1102 #x1106 #x110B #x1100 #x110C #x1112 #x1109 #x110E #x1111 #x11B8 #x1167 #x11AB #x1165 #x1103 #x1169 #x11BA #x11B7 #x1105 #x11C2 #x007B #x007C #x007D #x007E))
(defconst hangul-input-K3-Gaon38A-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-Gaon38A-layout-codes))

(defconst hangul-input-K3-2011-layout-codes
  '(#x11A9 #x0025 #x11AC #x0024 #x0023 #x0026 #x1110 #x0028 #x0029 #x007E #x002B #x002C #x005B #x002E #x1169 #x110F #x11C2 #x11BB #x11B8 #x116D #x1172 #x1163 #x1168 #x1174 #x116E #x0034 #x1107 #x003C #x005D #x003E #x003F #x11B0 #x11AE #x0040 #x11BF #x11B2 #x11BD #x11B1 #x0021 #x0030 #x0037 #x0031 #x0032 #x0033 #x0022 #x0027 #x0038 #x0039 #x11C1 #x11B6 #x11AD #x1164 #x0036 #x11AA #x11C0 #x11B9 #x0035 #x11BE #x00B7 #x003D #x003A #x005E #x002A #x003B #x11BC #x116E #x1166 #x1175 #x1167 #x1161 #x1173 #x1102 #x1106 #x110B #x1100 #x110C #x1112 #x1109 #x110E #x1111 #x11BA #x1165 #x11AB #x1162 #x1103 #x1169 #x11AF #x11A8 #x1105 #x11B7 #x002D #x005C #x002F #x005F))
(defconst hangul-input-K3-2011-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-2011-layout-codes))

(defconst hangul-input-K3-2012-layout-codes
  '(#x0021 #x002F #x0023 #x0024 #x0025 #x0026 #x1110 #x0028 #x0029 #x002A #x002B #x002C #x002D #x002E #x1169 #x110F #x11C2 #x11BB #x11B8 #x116D #x1172 #x1163 #x1168 #x1174 #x116E #x0034 #x1107 #x003C #x003D #x003E #x003F #x0040 #x11AE #x003B #x11BF #x11B0 #x11BD #x11B1 #x003A #x0030 #x0037 #x0031 #x0032 #x0033 #x0022 #x0027 #x0038 #x0039 #x11C1 #x11B6 #x11AD #x1164 #x0036 #x11A9 #x11C0 #x11B9 #x0035 #x11BE #x005B #x005C #x005D #x005E #x005F #x0060 #x11BC #x116E #x1166 #x1175 #x1167 #x1161 #x1173 #x1102 #x1106 #x110B #x1100 #x110C #x1112 #x1109 #x110E #x1111 #x11BA #x1165 #x11AB #x1162 #x1103 #x1169 #x11AF #x11A8 #x1105 #x11B7 #x007B #x007C #x007D #x007E))
(defconst hangul-input-K3-2012-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-2012-layout-codes))

(defconst hangul-input-K3-14-proposal-layout-codes
  '(#x0021 #x0022 #x0023 #x0024 #x0025 #x0026 #x1110 #x0028 #x0029 #x002A #x002B #x002C #x002D #x002E #x1169 #x110F #x11C2 #x11BB #x11B8 #x116D #x1172 #x1163 #x1168 #x1174 #x116E #x003A #x1107 #x0032 #x003D #x0033 #x003F #x0040 #x11AE #x002F #x11B5 #x1164 #x11BD #x11B4 #x11B0 #x0027 #x0038 #x0034 #x0035 #x0036 #x0031 #x0030 #x0039 #x003B #x11C1 #x11AC #x11AD #x003C #x0037 #x11BF #x11C0 #x11B9 #x003E #x11BE #x005B #x005C #x005D #x005E #x005F #x0060 #x11BC #x116E #x1166 #x1175 #x1167 #x1161 #x1173 #x1102 #x1106 #x110B #x1100 #x110C #x1112 #x1109 #x110E #x1111 #x11BA #x1162 #x11AB #x1165 #x1103 #x1169 #x11AF #x11A8 #x1105 #x11B7 #x007B #x007C #x007D #x007E #x0000))
(defconst hangul-input-K3-14-proposal-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-14-proposal-layout-codes))

(defconst hangul-input-K3-2014-layout-codes
  '((#x0021 #x0000) (#x002F #x0000) (#x0023 #x0000) (#x0024 #x0000) (#x0025 #x0000) (#x0026 #x0000) (#x1110 #x0000) (#x0028 #x0000) (#x0029 #x0000) (#x002A #x0000) (#x002B #x0000) (#x002C #x0000) (#x002D #x0000) (#x002E #x0000) (#x1169 #x1169) (#x110F #x0000) (#x11C2 #x0000) (#x11BB #x0000) (#x11B8 #x0000) (#x116D #x0000) (#x1172 #x0000) (#x1163 #x0000) (#x1168 #x0000) (#x1174 #x0000) (#x116E #x116E) (#x0034 #x0000) (#x1107 #x0000) (#x003C #x0000) (#x003D #x0000) (#x003E #x0000) (#x003F #x0000) (#x0040 #x0000) (#x11B9 #x11B9) (#x003B #x0000) (#x11BF #x11AA) (#x11AE #x11B2) (#x11BD #x11AC) (#x11C0 #x11B4) (#x003A #x0000) (#x0030 #x0000) (#x0037 #x0000) (#x0031 #x0000) (#x0032 #x0000) (#x0033 #x0000) (#x0022 #x0000) (#x0027 #x0000) (#x0038 #x0000) (#x0039 #x0000) (#x11B6 #x11B6) (#x11BE #x11B3) (#x11AD #x11AD) (#x1164 #x0000) (#x0036 #x0000) (#x11C1 #x11B5) (#x11B0 #x11B0) (#x11A9 #x11A9) (#x0035 #x0000) (#x11B1 #x11B1) (#x005B #x005B) (#x005C #x005C) (#x005D #x005D) (#x005E #x005E) (#x005F #x005F) (#x0060 #x0060) (#x11BC #x0000) (#x116E #x0000) (#x1166 #x0000) (#x1175 #x0000) (#x1167 #x0000) (#x1161 #x0000) (#x1173 #x0000) (#x1102 #x0000) (#x1106 #x0000) (#x110B #x0000) (#x1100 #x0000) (#x110C #x0000) (#x1112 #x0000) (#x1109 #x0000) (#x110E #x0000) (#x1111 #x0000) (#x11BA #x0000) (#x1165 #x0000) (#x11AB #x0000) (#x1162 #x0000) (#x1103 #x0000) (#x1169 #x0000) (#x11AF #x0000) (#x11A8 #x0000) (#x1105 #x0000) (#x11B7 #x0000) (#x007B #x0000) (#x007C #x0000) (#x007D #x0000) (#x007E #x0000)))
(defconst hangul-input-K3-2014-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-2014-layout-codes))

(defconst hangul-input-K3-2015-layout-codes
  '((#x0021 #x0000) (#x002F #x0000) (#x0023 #x0000) (#x0024 #x0000) (#x0025 #x0000) (#x0026 #x0000) (#x1110 #x0000) (#x0028 #x0000) (#x0029 #x0000) (#x002A #x0000) (#x002B #x0000) (#x002C #x0000) (#x002D #x0000) (#x002E #x0000) (#x1169 #x1169) (#x110F #x0000) (#x11AE #x0000) (#x11BB #x0000) (#x11B8 #x0000) (#x116D #x0000) (#x1172 #x0000) (#x1163 #x0000) (#x1168 #x0000) (#x1174 #x0000) (#x116E #x116E) (#x0034 #x0000) (#x1107 #x0000) (#x003C #x0000) (#x003D #x0000) (#x003E #x0000) (#x003F #x0000) (#x0040 #x0000) (#x11B4 #x11B4) (#x003B #x0000) (#x11C0 #x11B5) (#x11C2 #x11B2) (#x11BD #x11AC) (#x11C1 #x11B1) (#x003A #x0000) (#x0030 #x0000) (#x0037 #x0000) (#x0031 #x0000) (#x0032 #x0000) (#x0033 #x0000) (#x0022 #x0000) (#x0027 #x0000) (#x0038 #x0000) (#x0039 #x0000) (#x11A9 #x11A9) (#x11BE #x11B6) (#x11AD #x11AD) (#x1164 #x0000) (#x0036 #x0000) (#x11BF #x11AA) (#x11B0 #x11B0) (#x11B9 #x11B9) (#x0035 #x0000) (#x11B3 #x11B3) (#x005B #x0000) (#x005C #x0000) (#x005D #x0000) (#x005E #x0000) (#x005F #x0000) (#x0060 #x0000) (#x11BC #x0000) (#x116E #x0000) (#x1166 #x0000) (#x1175 #x0000) (#x1167 #x0000) (#x1161 #x0000) (#x1173 #x0000) (#x1102 #x0000) (#x1106 #x0000) (#x110B #x0000) (#x1100 #x0000) (#x110C #x0000) (#x1112 #x0000) (#x1109 #x0000) (#x110E #x0000) (#x1111 #x0000) (#x11BA #x0000) (#x1165 #x0000) (#x11AB #x0000) (#x1162 #x0000) (#x1103 #x0000) (#x1169 #x0000) (#x11AF #x0000) (#x11A8 #x0000) (#x1105 #x0000) (#x11B7 #x0000) (#x007B #x0000) (#x007C #x0000) (#x007D #x0000) (#x007E #x0000)))
(defconst hangul-input-K3-2015-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-2015-layout-codes))

(defconst hangul-input-K3-2015y-layout-codes
  '(#x11F9 #x002F #x0023 #x0024 #x0025 #x0026 #x1110 #x0028 #x0029 #x002A #x002B #x002C #x002D #x002E #x1169 #x110F #x11C2 #x11BB #x11B8 #x116D #x1172 #x1163 #x1168 #x1174 #x116E #x003A #x1107 #x113C #x003D #x113E #x003F #x0040 #x11F0 #x0021 #x11C0 #x11AE #x11BD #x11C1 0X119E #x00B7 #x1154 #x114C #x114E #x1150 #x1159 #x1140 #x1155 #x003B #x11EB #x11BE #x0000 #x1164 #x302E #x11BF #x0000 #x0000 0X302F #x0000 #x005B #x005C #x005D #x005E #x005F #x0060 #x11BC #x116E #x1166 #x1175 #x1167 #x1161 #x1173 #x1102 #x1106 #x110B #x1100 #x110C #x1112 #x1109 #x110E #x1111 #x11BA #x1165 #x11AB #x1162 #x1103 #x1169 #x11AF #x11A8 #x1105 #x11B7 #x0027 #x007C #x0022 #x007E))
(defconst hangul-input-K3-2015y-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-2015y-layout-codes))

(defconst hangul-input-K3-2015M-layout-codes
  '((#x0021 #x0000) (#x002F #x0000) (#x0023 #x0000) (#x0024 #x0000) (#x0025 #x0000) (#x0026 #x0000) (#x1110 #x0000) (#x0028 #x0000) (#x0029 #x0000) (#x002A #x0000) (#x002B #x0000) (#x002C #x0000) (#x002D #x0000) (#x002E #x0000) (#x1169 #x1169) (#x110F #x0000) (#x11AE #x0000) (#x11BB #x0000) (#x11B8 #x0000) (#x116D #x0000) (#x1172 #x0000) (#x1163 #x0000) (#x1168 #x0000) (#x1174 #x0000) (#x116E #x116E) (#x0034 #x0000) (#x1107 #x0000) (#x003C #x0000) (#x003D #x0000) (#x003E #x0000) (#x003F #x0000) (#x0040 #x0000) (#x11B4 #x11B4) (#x003B #x0000) (#x11C0 #x11B5) (#x11C2 #x11B2) (#x11BD #x11AC) (#x11C1 #x11B1) (#x003A #x0000) (#x0030 #x0000) (#x0037 #x0000) (#x0031 #x0000) (#x0032 #x0000) (#x0033 #x0000) (#x0022 #x0000) (#x0027 #x0000) (#x0038 #x0000) (#x0039 #x0000) (#x11A9 #x11A9) (#x11BE #x11B6) (#x11AD #x11AD) (#x1164 #x0000) (#x0036 #x0000) (#x11BF #x11AA) (#x11B0 #x11B0) (#x11B9 #x11B9) (#x0035 #x0000) (#x11B3 #x11B3) (#x005B #x0000) (#x005C #x0000) (#x005D #x0000) (#x005E #x0000) (#x005F #x0000) (#x0060 #x0000) (#x11BC #x0000) (#x116E #x0000) (#x1166 #x0000) (#x1175 #x0000) (#x1167 #x0000) (#x1161 #x0000) (#x1173 #x0000) (#x1102 #x0000) (#x1106 #x0000) (#x110B #x0000) (#x1100 #x0000) (#x110C #x0000) (#x1112 #x0000) (#x1109 #x0000) (#x110E #x0000) (#x1111 #x0000) (#x11BA #x0000) (#x1162 #x0000) (#x11AB #x0000) (#x1165 #x0000) (#x1103 #x0000) (#x1169 #x0000) (#x11AF #x0000) (#x11A8 #x0000) (#x1105 #x0000) (#x11B7 #x0000) (#x007B #x0000) (#x007C #x0000) (#x007D #x0000) (#x007E #x0000)))
(defconst hangul-input-K3-2015M-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-2015M-layout-codes))

(defconst hangul-input-K3-2015P-layout-codes
  '((#x0021 #x0000) (#x002F #x0000) (#x0023 #x0000) (#x0024 #x0000) (#x0025 #x0000) (#x0026 #x0000) (#x1110 #x0000) (#x0028 #x0000) (#x0029 #x0000) (#x002A #x0000) (#x002B #x0000) (#x002C #x0000) (#x002D #x0000) (#x002E #x0000) (#x1169 #x1169) (#x110F #x0000) (#x11AE #x0000) (#x11BB #x0000) (#x11B8 #x0000) (#x116D #x0000) (#x1172 #x0000) (#x1163 #x0000) (#x1168 #x0000) (#x1174 #x0000) (#x116E #x116E) (#x0034 #x0000) (#x1107 #x0000) (#x003C #x0000) (#x003D #x0000) (#x003E #x0000) (#x003F #x0000) (#x0040 #x0000) (#x11B9 #x11B9) (#x003B #x0000) (#x11C0 #x11B4) (#x11C2 #x11B2) (#x11BD #x11AC) (#x11C1 #x11B5) (#x003A #x0000) (#x0030 #x0000) (#x0037 #x0000) (#x0031 #x0000) (#x0032 #x0000) (#x0033 #x0000) (#x0022 #x0000) (#x0027 #x0000) (#x0038 #x0000) (#x0039 #x0000) (#x11B6 #x11B6) (#x11BE #x11B3) (#x11AD #x11AD) (#x1164 #x0000) (#x0036 #x0000) (#x11BF #x11AA) (#x11B0 #x11B0) (#x11A9 #x11A9) (#x0035 #x0000) (#x11B1 #x11B1) (#x005B #x0000) (#x005C #x0000) (#x005D #x0000) (#x005E #x0000) (#x005F #x0000) (#x0060 #x0000) (#x11BC #x0000) (#x116E #x0000) (#x1166 #x0000) (#x1175 #x0000) (#x1167 #x0000) (#x1161 #x0000) (#x1173 #x0000) (#x1102 #x0000) (#x1106 #x0000) (#x110B #x0000) (#x1100 #x0000) (#x110C #x0000) (#x1112 #x0000) (#x1109 #x0000) (#x110E #x0000) (#x1111 #x0000) (#x11BA #x0000) (#x1165 #x0000) (#x11AB #x0000) (#x1162 #x0000) (#x1103 #x0000) (#x1169 #x0000) (#x11AF #x0000) (#x11A8 #x0000) (#x1105 #x0000) (#x11B7 #x0000) (#x007B #x0000) (#x007C #x0000) (#x007D #x0000) (#x007E #x0000)))
(defconst hangul-input-K3-2015P-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-2015P-layout-codes))

(defconst hangul-input-K3-P3-layout-codes
  '((#x0021 #x0000) (#x0022 #x0000) (#x0023 #x0000) (#x0024 #x0000) (#x0025 #x0000) (#x0026 #x0000) (#x1110 #x0000) (#x0028 #x0000) (#x0029 #x0000) (#x002A #x0000) (#x002B #x0000) (#x002C #x0000) (#x002D #x0000) (#x002E #x0000) (#x1169 #x1169) (#x110F #x0000) (#x11BF #x0000) (#x11BB #x0000) (#x11B8 #x0000) (#x116D #x0000) (#x1172 #x0000) (#x1163 #x0000) (#x1168 #x0000) (#x1173 #x1173) (#x116E #x116E) (#x003A #x0000) (#x1107 #x0000) (#x0032 #x0000) (#x003D #x0000) (#x0033 #x0000) (#x003F #x0000) (#x0040 #x0000) (#x11B9 #x11B9) (#x003E #x0000) (#x11AE #x11AA) (#x11C2 #x11B2) (#x11C0 #x11B4) (#x11C1 #x11B5) (#x003C #x0000) (#x0027 #x0000) (#x0038 #x0000) (#x0034 #x0000) (#x0035 #x0000) (#x0036 #x0000) (#x0031 #x0000) (#x0030 #x0000) (#x0039 #x0000) (#x003B #x0000) (#x11B6 #x11B6) (#x11BE #x11B3) (#x11AD #x11AD) (#x1164 #x0000) (#x0037 #x0000) (#x11BD #x11AC) (#x11B0 #x11B0) (#x11A9 #x11A9) (#x002F #x0000) (#x11B1 #x11B1) (#x005B #x0000) (#x005C #x0000) (#x005D #x0000) (#x005E #x0000) (#x005F #x0000) (#x0060 #x0000) (#x11BC #x0000) (#x116E #x0000) (#x1166 #x0000) (#x1175 #x0000) (#x1167 #x0000) (#x1161 #x0000) (#x1173 #x0000) (#x1102 #x0000) (#x1106 #x0000) (#x110B #x0000) (#x1100 #x0000) (#x110C #x0000) (#x1112 #x0000) (#x1109 #x0000) (#x110E #x0000) (#x1111 #x0000) (#x11BA #x0000) (#x1165 #x0000) (#x11AB #x0000) (#x1162 #x0000) (#x1103 #x0000) (#x1169 #x0000) (#x11AF #x0000) (#x11A8 #x0000) (#x1105 #x0000) (#x11B7 #x0000) (#x007B #x0000) (#x007C #x0000) (#x007D #x0000) (#x007E #x0000)))
(defconst hangul-input-K3-P3-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-P3-layout-codes))

(defconst hangul-input-K3-P2-layout-codes
  '((#x0021 #x0000) (#x002F #x0000) (#x0023 #x0000) (#x0024 #x0000) (#x0025 #x0000) (#x0026 #x0000) (#x1110 #x0000) (#x0028 #x0000) (#x0029 #x0000) (#x002A #x0000) (#x002B #x0000) (#x002C #x0000) (#x002D #x0000) (#x002E #x0000) (#x1169 #x1169) (#x110F #x0000) (#x11BF #x0000) (#x11BB #x0000) (#x11B8 #x0000) (#x116D #x0000) (#x1172 #x0000) (#x1163 #x0000) (#x1168 #x0000) (#x1173 #x1173) (#x116E #x116E) (#x0034 #x0000) (#x1107 #x0000) (#x003C #x0000) (#x003D #x0000) (#x003E #x0000) (#x003F #x0000) (#x0040 #x0000) (#x11B9 #x11B9) (#x003B #x0000) (#x11AE #x11AA) (#x11C2 #x11B2) (#x11C0 #x11B4) (#x11C1 #x11B5) (#x003A #x0000) (#x0030 #x0000) (#x0037 #x0000) (#x0031 #x0000) (#x0032 #x0000) (#x0033 #x0000) (#x0022 #x0000) (#x0027 #x0000) (#x0038 #x0000) (#x0039 #x0000) (#x11B6 #x11B6) (#x11BE #x11B3) (#x11AD #x11AD) (#x1164 #x0000) (#x0036 #x0000) (#x11BD #x11AC) (#x11B0 #x11B0) (#x11A9 #x11A9) (#x0035 #x0000) (#x11B1 #x11B1) (#x005B #x0000) (#x005C #x0000) (#x005D #x0000) (#x005E #x0000) (#x005F #x0000) (#x0060 #x0000) (#x11BC #x0000) (#x116E #x0000) (#x1166 #x0000) (#x1175 #x0000) (#x1167 #x0000) (#x1161 #x0000) (#x1173 #x0000) (#x1102 #x0000) (#x1106 #x0000) (#x110B #x0000) (#x1100 #x0000) (#x110C #x0000) (#x1112 #x0000) (#x1109 #x0000) (#x110E #x0000) (#x1111 #x0000) (#x11BA #x0000) (#x1165 #x0000) (#x11AB #x0000) (#x1162 #x0000) (#x1103 #x0000) (#x1169 #x0000) (#x11AF #x0000) (#x11A8 #x0000) (#x1105 #x0000) (#x11B7 #x0000) (#x007B #x0000) (#x007C #x0000) (#x007D #x0000) (#x007E #x0000)))
(defconst hangul-input-K3-P2-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-P2-layout-codes))

(defconst hangul-input-K3-D1-layout-codes
  '((#x0021 #x0000) (#x002F #x0000) (#x0023 #x0000) (#x0024 #x0000) (#x0025 #x0000) (#x0026 #x0000) (#x1110 #x0000) (#x0028 #x0000) (#x0029 #x0000) (#x002A #x0000) (#x002B #x0000) (#x002C #x0000) (#x002D #x0000) (#x002E #x0000) (#x1169 #x1169) (#x110F #x0000) (#x11BF #x0000) (#x11BB #x0000) (#x11C0 #x0000) (#x116D #x0000) (#x1172 #x0000) (#x1163 #x0000) (#x1168 #x0000) (#x1174 #x0000) (#x116E #x116E) (#x003A #x0000) (#x1107 #x0000) (#x0032 #x0000) (#x003D #x0000) (#x0033 #x0000) (#x003F #x0000) (#x0040 #x0000) (#x11B9 #x0000) (#x003E #x0000) (#x11AE #x0000) (#x11C2 #x0000) (#x11B8 #x0000) (#x11BD #x0000) (#x11C1 #x0000) (#x0022 #x0000) (#x0038 #x1174) (#x0034 #x0000) (#x0035 #x0000) (#x0036 #x0000) (#x0031 #x0000) (#x0030 #x0000) (#x0039 #x0000) (#x003B #x0000) (#x11B6 #x0000) (#x1164 #x0000) (#x11AD #x0000) (#x003C #x0000) (#x0037 #x0000) (#x11BE #x0000) (#x11B0 #x0000) (#x11A9 #x0000) (#x0027 #x0000) (#x11B1 #x0000) (#x005B #x0000) (#x005C #x0000) (#x005D #x0000) (#x005E #x0000) (#x005F #x0000) (#x00B7 #x0000) (#x11BC #x0000) (#x116E #x0000) (#x1166 #x0000) (#x1175 #x0000) (#x1167 #x0000) (#x1161 #x0000) (#x1173 #x0000) (#x1102 #x1168) (#x1106 #x1174) (#x110B #x0000) (#x1100 #x0000) (#x110C #x0000) (#x1112 #x0000) (#x1109 #x0000) (#x110E #x116E) (#x1111 #x116E) (#x11BA #x0000) (#x1162 #x0000) (#x11AB #x0000) (#x1165 #x0000) (#x1103 #x0000) (#x1169 #x0000) (#x11AF #x0000) (#x11A8 #x0000) (#x1105 #x1168) (#x11B7 #x0000) (#x007B #x0000) (#x007C #x0000) (#x007D #x0000) (#x007E #x0000)))
(defconst hangul-input-K3-D1-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-D1-layout-codes))

(defconst hangul-input-K3-D1-capslock-layout-codes
  '(#x0021 #x002F #x0023 #x0024 #x0025 #x0026 #x00AE #x0028 #x0029 #x002A #x002B #x3001 #x002D #x3002 #x00A9 #x3015 #x203D #xFFE1 #x20AC #xFFE0 #x2030 #x00B6 #x00A7 #x203B #x3014 #x003A #x2020 #x0032 #x003D #x0033 #x003F #x0040 #x2190 #x2198 #x2195 #x2194 #x2022 #x2196 #x2197 #x003E #x0038 #x0034 #x0035 #x0036 #x0031 #x0030 #x0039 #x003B #x25B2 #x00F7 #x2192 #x00B1 #x0037 #x2199 #x25A0 #x2191 #x003C #x2193 #x005B #xFFE6 #x005D #x005E #x005F #x00B7 #x300E #x2265 #x300B #x300A #x25CB #x3008 #x2264 #x0022 #x261E #x2015 #x2026 #x0060 #x2122 #x3003 #x00B0 #x2021 #x25B3 #x00D7 #x300C #x2260 #x261C #x3009 #x25A1 #x300D #x0027 #x300F #x007B #xFFE5 #x007D #x007E))
(defconst hangul-input-K3-D1-capslock-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-D1-capslock-layout-codes))

(defconst hangul-input-K3-D1-y-layout-codes
  '((#x0021 #x0000) (#x002F #x0000) (#x0023 #x0000) (#x0024 #x0000) (#x0025 #x0000) (#x005B #x0000) (#x1110 #x0000) (#x0028 #x0000) (#x0029 #x0000) (#x005D #x0000) (#x002B #x0000) (#x002C #x0000) (#x002D #x0000) (#x002E #x0000) (#x1169 #x1169) (#x110F #x0000) (#x11BF #x0000) (#x11BB #x0000) (#x11C0 #x0000) (#x116D #x0000) (#x1172 #x0000) (#x1163 #x0000) (#x1168 #x0000) (#x1174 #x0000) (#x116E #x116E) (#x003A #x0000) (#x1107 #x0000) (#x113C #x0000) (#x003D #x0000) (#x113E #x0000) (#x003F #x0000) (#x0040 #x0000) (#x11F0 #x0000) (#x0021 #x0000) (#x11AE #x0000) (#x11C2 #x0000) (#x11B8 #x0000) (#x11BD #x0000) (#x11C1 #x0000) (#x2015 #x0000) (#x1154 #x0000) (#x114C #x0000) (#x114E #x0000) (#x1150 #x0000) (#x1159 #x0000) (#x1140 #x0000) (#x1155 #x0000) (#x2026 #x0000) (#x11EB #x0000) (#x1164 #x0000) (#x11F9 #x0000) (#x119E #x0000) (#x302E #x0000) (#x11BE #x0000) (#x11AF #x0000) (#x11A8 #x0000) (#x302F #x0000) (#x11B7 #x0000) (#x300C #x0000) (#x3002 #x0000) (#x300D #x0000) (#x005E #x0000) (#x005F #x0000) (#x00B7 #x0000) (#x11BC #x0000) (#x116E #x0000) (#x1166 #x0000) (#x1175 #x0000) (#x1167 #x0000) (#x1161 #x0000) (#x1173 #x0000) (#x1102 #x0000) (#x1106 #x0000) (#x110B #x0000) (#x1100 #x0000) (#x110C #x0000) (#x1112 #x0000) (#x1109 #x0000) (#x110E #x0000) (#x1111 #x0000) (#x11BA #x0000) (#x1162 #x0000) (#x11AB #x0000) (#x1165 #x0000) (#x1103 #x0000) (#x1169 #x0000) (#x11AF #x0000) (#x11A8 #x0000) (#x1105 #x0000) (#x11B7 #x0000) (#x300E #x0000) (#x3001 #x0000) (#x300F #x0000) (#x203B #x0000)))
(defconst hangul-input-K3-D1-y-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-D1-y-layout-codes))

(defconst hangul-input-K3-D2-layout-codes
  '((#x0021 #x0000) (#x002F #x0000) (#x0023 #x0000) (#x0024 #x0000) (#x0025 #x0000) (#x0026 #x0000) (#x1110 #x0000) (#x0028 #x0000) (#x0029 #x0000) (#x002A #x0000) (#x002B #x0000) (#x002C #x0000) (#x002D #x0000) (#x002E #x0000) (#x1169 #x1169) (#x110F #x0000) (#x11BF #x0000) (#x11BB #x0000) (#x11C0 #x0000) (#x116D #x0000) (#x1172 #x0000) (#x1163 #x0000) (#x1168 #x0000) (#x1174 #x0000) (#x116E #x116E) (#x003A #x0000) (#x1107 #x0000) (#x0032 #x0000) (#x003D #x0000) (#x0033 #x0000) (#x003F #x0000) (#x0040 #x0000) (#x11B9 #x0000) (#x003E #x0000) (#x11AE #x0000) (#x11C2 #x0000) (#x11B8 #x0000) (#x11C1 #x0000) (#x11BD #x0000) (#x0022 #x0000) (#x0038 #x0000) (#x0034 #x0000) (#x0035 #x0000) (#x0036 #x0000) (#x0031 #x0000) (#x0030 #x0000) (#x0039 #x0000) (#x003B #x0000) (#x11B6 #x0000) (#x1164 #x0000) (#x11AD #x0000) (#x11BE #x0000) (#x0037 #x0000) (#x003C #x0000) (#x11B0 #x0000) (#x11A9 #x0000) (#x0027 #x0000) (#x11B1 #x0000) (#x005B #x0000) (#x005C #x0000) (#x005D #x0000) (#x005E #x0000) (#x005F #x0000) (#x0060 #x0000) (#x11BC #x0000) (#x116E #x0000) (#x1166 #x0000) (#x1175 #x0000) (#x1167 #x0000) (#x1161 #x0000) (#x1173 #x0000) (#x1102 #x11A2) (#x1106 #x0000) (#x110B #x0000) (#x1100 #x0000) (#x110C #x0000) (#x1112 #x0000) (#x1109 #x0000) (#x110E #x0000) (#x1111 #x0000) (#x11BA #x0000) (#x1162 #x0000) (#x11AB #x0000) (#x1165 #x0000) (#x1103 #x0000) (#x1169 #x0000) (#x11AF #x0000) (#x11A8 #x0000) (#x1105 #x119E) (#x11B7 #x0000) (#x007B #x0000) (#x007C #x0000) (#x007D #x0000) (#x007E #x0000)))
(defconst hangul-input-K3-D2-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-D2-layout-codes))

(defconst hangul-input-K3-D2-capslock-layout-codes
  '(#x25BC #x00AE #x20AC #x00A4 #x2031 #x2640 #x2026 #x300E #x300F #x2116 #x002B #x0032 #x2015 #x0033 #x002C #x300D #x25BD #x25C7 #xFFE1 #xFFE0 #x2030 #x00B6 #x00A7 #x203B #x300C #x02D0 #x002E #x3001 #x003D #x3002 #x00A9 #x25C6 #x2196 #x2265 #x2195 #x2605 #x2022 #x300A #x300B #x2205 #x261E #x00B1 #x2225 #x221E #xFFE2 #x2122 #x00B0 #x2021 #x25B2 #x00F7 #x2197 #x2252 #x261C #x2264 #x25A0 #x2198 #x2312 #x2199 #x3010 #xFFE6 #x3011 #x2642 #x002D #x2713 #x2190 #x003E #x2194 #x2606 #x25CB #x3008 #x3009 #x00B7 #x0038 #x0034 #x0035 #x0036 #x0031 #x0030 #x0039 #x2020 #x25B3 #x00D7 #x2192 #x2260 #x0037 #x003C #x25A1 #x2191 #x3003 #x2193 #x3014 #xFFE5 #x3015 #x2611))
(defconst hangul-input-K3-D2-capslock-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-D2-capslock-layout-codes))

(defconst hangul-input-K3-D2-y-layout-codes
  '((#x0021 #x0000) (#x002F #x0000) (#x0023 #x0000) (#x0024 #x0000) (#x0025 #x0000) (#x0026 #x0000) (#x1110 #x0000) (#x0028 #x0000) (#x0029 #x0000) (#x002A #x0000) (#x002B #x0000) (#x002C #x0000) (#x002D #x0000) (#x002E #x0000) (#x1169 #x1169) (#x110F #x0000) (#x11BF #x0000) (#x11BB #x0000) (#x11C0 #x0000) (#x116D #x0000) (#x1172 #x0000) (#x1163 #x0000) (#x1168 #x0000) (#x1174 #x0000) (#x116E #x116E) (#x003A #x0000) (#x1107 #x0000) (#x113C #x0000) (#x003D #x0000) (#x113E #x0000) (#x003F #x0000) (#x0040 #x0000) (#x11F0 #x0000) (#x003E #x0000) (#x11AE #x0000) (#x11C2 #x0000) (#x11B8 #x0000) (#x11C1 #x0000) (#x11BD #x0000) (#x0022 #x0000) (#x1154 #x0000) (#x114C #x0000) (#x114E #x0000) (#x1150 #x0000) (#x1159 #x0000) (#x1140 #x0000) (#x1155 #x0000) (#x003B #x0000) (#x11EB #x0000) (#x1164 #x0000) (#x11F9 #x0000) (#x11BE #x0000) (#x302E #x0000) (#x003C #x0000) (#x11B0 #x0000) (#x11A8 #x0000) (#x0027 #x0000) (#x11B1 #x0000) (#x005B #x0000) (#x005C #x0000) (#x005D #x0000) (#x005E #x0000) (#x005F #x0000) (#x0060 #x0000) (#x11BC #x0000) (#x116E #x0000) (#x1166 #x0000) (#x1175 #x0000) (#x1167 #x0000) (#x1161 #x0000) (#x1173 #x0000) (#x1102 #x0000) (#x1106 #x0000) (#x110B #x0000) (#x1100 #x0000) (#x110C #x0000) (#x1112 #x0000) (#x1109 #x0000) (#x110E #x0000) (#x1111 #x0000) (#x11BA #x0000) (#x1162 #x0000) (#x11AB #x0000) (#x1165 #x0000) (#x1103 #x0000) (#x1169 #x0000) (#x11AF #x0000) (#x119E #x0000) (#x1105 #x0000) (#x11B7 #x0000) (#x007B #x0000) (#x007C #x0000) (#x007D #x0000) (#x007E #x0000)))
(defconst hangul-input-K3-D2-y-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-D2-y-layout-codes))

(defconst hangul-input-K3-18Na-layout-codes
  '((#x0021 #x0000) (#x0022 #x0000) (#x0023 #x0000) (#x0024 #x0000) (#x0025 #x0000) (#x0026 #x0000) (#x0027 #x0000) (#x0028 #x0000) (#x0029 #x0000) (#x002A #x0000) (#x002B #x0000) (#x002C #x0000) (#x002D #x0000) (#x002E #x0000) (#x002F #x0000) (#x0030 #x0000) (#x0031 #x0000) (#x0032 #x0000) (#x0033 #x0000) (#x0034 #x0000) (#x0035 #x0000) (#x0036 #x0000) (#x0037 #x0000) (#x0038 #x0000) (#x0039 #x0000) (#x003A #x0000) (#x11BD #x11BE) (#x003C #x0000) (#x003D #x0000) (#x003E #x0000) (#x003F #x0000) (#x0040 #x0000) (#x1106 #x0000) (#x11B8 #x11C1) (#x110E #x0000) (#x110B #x0000) (#x1104 #x0000) (#x1105 #x0000) (#x1112 #x0000) (#x11AB #x11C0) (#x11BC #x11C2) (#x0000 #x0000) (#x0000 #x0000) (#x003B #x0000) (#x11B7 #x11AE) (#x11AF #x11BF) (#x1164 #x0000) (#x1168 #x0000) (#x1108 #x0000) (#x1101 #x0000) (#x1102 #x0000) (#x110A #x0000) (#x11BA #x0000) (#x1111 #x0000) (#x110D #x0000) (#x1110 #x0000) (#x11A8 #x0000) (#x110F #x0000) (#x005B #x0000) (#x005C #x0000) (#x005D #x0000) (#x005E #x0000) (#x005F #x0000) (#x0060 #x0000) (#x1106 #x0000) (#x1172 #x0000) (#x110E #x0000) (#x110B #x0000) (#x1103 #x0000) (#x1105 #x0000) (#x1112 #x0000) (#x1169 #x11AD) (#x1163 #x0000) (#x1165 #x11B9) (#x1161 #x11B0) (#x1175 #x0000) (#x1173 #x0000) (#x116E #x0000) (#x1162 #x0000) (#x1166 #x0000) (#x1107 #x0000) (#x1100 #x0000) (#x1102 #x0000) (#x1109 #x0000) (#x1167 #x0000) (#x1111 #x0000) (#x110c #x0000) (#x1110 #x0000) (#x116D #x0000) (#x110F #x0000) (#x007B #x0000) (#x007C #x0000) (#x007D #x0000) (#x007E #x0000)))
(defconst hangul-input-K3-18Na-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-18Na-layout-codes))

(defconst hangul-input-K3-Sin3-1995-layout-codes
  '((#x0021 #x0000) (#x0022 #x0000) (#x0023 #x0000) (#x0024 #x0000) (#x0025 #x0000) (#x0026 #x0000) (#x1110 #x0000) (#x0028 #x0000) (#x0029 #x0000) (#x002A #x0000) (#x002B #x0000) (#x002C #x0000) (#x002D #x0000) (#x002E #x0000) (#x110F #x1169) (#x0030 #x0000) (#x0031 #x0000) (#x0032 #x0000) (#x0033 #x0000) (#x0034 #x0000) (#x0035 #x0000) (#x0036 #x0000) (#x0037 #x0000) (#x0038 #x0000) (#x0039 #x0000) (#x003A #x0000) (#x1107 #x0000) (#x003C #x0000) (#x003D #x0000) (#x003E #x0000) (#x003F #x0000) (#x0040 #x0000) (#x1164 #x0000) (#x116E #x0000) (#x1166 #x0000) (#x1175 #x0000) (#x1167 #x0000) (#x1161 #x0000) (#x1173 #x0000) (#x0000 #x0000) (#x116E #x0000) (#x003B #x0000) (#x0027 #x0000) (#x0000 #x0000) (#x002F #x0000) (#x0000 #x0000) (#x116E #x0000) (#x1169 #x0000) (#x1174 #x0000) (#x1162 #x0000) (#x1168 #x0000) (#x1165 #x0000) (#x0000 #x0000) (#x1169 #x0000) (#x1163 #x0000) (#x116D #x0000) (#x0000 #x0000) (#x1172 #x0000) (#x005B #x0000) (#x005C #x0000) (#x005D #x0000) (#x005E #x0000) (#x005F #x0000) (#x0060 #x0000) (#x11BC #x0000) (#x11BB #x0000) (#x11BE #x0000) (#x11C2 #x0000) (#x11B8 #x0000) (#x11BD #x0000) (#x11C1 #x0000) (#x1102 #x0000) (#x1106 #x116E) (#x110B #x0000) (#x1100 #x0000) (#x110C #x0000) (#x1112 #x0000) (#x1109 #x0000) (#x110E #x116E) (#x1111 #x1169) (#x11BA #x0000) (#x11AE #x0000) (#x11AB #x0000) (#x11C0 #x0000) (#x1103 #x0000) (#x11BF #x0000) (#x11AF #x0000) (#x11A8 #x0000) (#x1105 #x0000) (#x11B7 #x0000) (#x007B #x0000) (#x007C #x0000) (#x007D #x0000) (#x007E #x0000)))
(defconst hangul-input-K3-Sin3-1995-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-Sin3-1995-layout-codes))

(defconst hangul-input-K3-Sin3-BGN-layout-codes
  '((#x203B #x0000) (#x00B7 #x0000) (#x0023 #x0000) (#x0024 #x0000) (#x0025 #x0000) (#x0026 #x0000) (#x1110 #x0000) (#x0028 #x0000) (#x0029 #x0000) (#x002A #x0000) (#x002B #x0000) (#x002C #x0000) (#x002D #x0000) (#x002E #x0000) (#x110F #x1169) (#x0030 #x0000) (#x0031 #x0000) (#x0032 #x0000) (#x0033 #x0000) (#x0034 #x0000) (#x0035 #x0000) (#x0036 #x0000) (#x0037 #x0000) (#x0038 #x0000) (#x0039 #x0000) (#x003A #x0000) (#x1107 #x0000) (#x003C #x0000) (#x003D #x0000) (#x003E #x0000) (#x0021 #x0000) (#x0040 #x0000) (#x1172 #x0000) (#x116E #x0000) (#x1166 #x0000) (#x1175 #x0000) (#x1167 #x0000) (#x1161 #x0000) (#x1173 #x0000) (#x0000 #x0000) (#x1174 #x0000) (#x0022 #x0000) (#x003B #x0000) (#x0027 #x0000) (#x002F #x0000) (#x0000 #x0000) (#x116E #x0000) (#x1169 #x0000) (#x1164 #x0000) (#x1162 #x0000) (#x1168 #x0000) (#x1165 #x0000) (#x0000 #x0000) (#x1169 #x0000) (#x1163 #x0000) (#x116D #x0000) (#x0000 #x0000) (#x003F #x0000) (#x005B #x0000) (#x005C #x0000) (#x005D #x0000) (#x005E #x0000) (#x005F #x0000) (#x0060 #x0000) (#x11BC #x0000) (#x11BF #x0000) (#x11BE #x0000) (#x11AE #x0000) (#x11B8 #x0000) (#x11BB #x0000) (#x11BD #x0000) (#x1102 #x0000) (#x1106 #x1174) (#x110B #x0000) (#x1100 #x0000) (#x110C #x0000) (#x1112 #x0000) (#x1109 #x0000) (#x110E #x116E) (#x1111 #x1169) (#x11BA #x0000) (#x11C0 #x0000) (#x11AB #x0000) (#x11C1 #x0000) (#x1103 #x0000) (#x11C2 #x0000) (#x11AF #x0000) (#x11A8 #x0000) (#x1105 #x0000) (#x11B7 #x0000) (#x007B #x0000) (#x007C #x0000) (#x007D #x0000) (#x007E #x0000)))
(defconst hangul-input-K3-Sin3-BGN-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-Sin3-BGN-layout-codes))

(defconst hangul-input-K3-Sin3-2003-layout-codes
  '((#x0021 #x0000) (#x0022 #x0000) (#x0023 #x0000) (#x0024 #x0000) (#x0025 #x0000) (#x0026 #x0000) (#x1110 #x0000) (#x0028 #x0000) (#x0029 #x0000) (#x002A #x0000) (#x002B #x0000) (#x002C #x0000) (#x002D #x0000) (#x002E #x0000) (#x110F #x1169) (#x0030 #x0000) (#x0031 #x0000) (#x0032 #x0000) (#x0033 #x0000) (#x0034 #x0000) (#x0035 #x0000) (#x0036 #x0000) (#x0037 #x0000) (#x0038 #x0000) (#x0039 #x0000) (#x003A #x0000) (#x1107 #x0000) (#x003C #x0000) (#x003D #x0000) (#x003E #x0000) (#x003F #x0000) (#x0040 #x0000) (#x1172 #x11AC) (#x116E #x0000) (#x1166 #x11AA) (#x1175 #x11B9) (#x1167 #x11B2) (#x1161 #x0000) (#x1173 #x0000) (#x2018 #x0000) (#x1174 #x0000) (#x2019 #x0000) (#x003B #x0000) (#x0027 #x0000) (#x002F #x0000) (#x00B7 #x0000) (#x116E #x0000) (#x1169 #x0000) (#x1164 #x11B3) (#x1162 #x11B4) (#x1168 #x11AD) (#x1165 #x11B5) (#x201D #x0000) (#x1169 #x11B6) (#x1163 #x11B0) (#x116D #x11A9) (#x201C #x0000) (#x203B #x11B1) (#x005B #x119E) (#x005C #x0000) (#x005D #x0000) (#x005E #x0000) (#x005F #x0000) (#x0060 #x0000) (#x11BC #x11AC) (#x11BF #x0000) (#x11BE #x11AA) (#x11AE #x11B9) (#x11B8 #x11B2) (#x11BB #x0000) (#x11BD #x0000) (#x1102 #x0000) (#x1106 #x1174) (#x110B #x0000) (#x1100 #x0000) (#x110C #x0000) (#x1112 #x0000) (#x1109 #x0000) (#x110E #x116E) (#x1111 #x1169) (#x11BA #x11B3) (#x11C0 #x11B4) (#x11AB #x11AD) (#x11C1 #x11B5) (#x1103 #x0000) (#x11C2 #x11B6) (#x11AF #x11B0) (#x11A8 #x11A9) (#x1105 #x0000) (#x11B7 #x11B1) (#x007B #x0000) (#x007C #x0000) (#x007D #x0000) (#x007E #x0000)))
(defconst hangul-input-K3-Sin3-2003-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-Sin3-2003-layout-codes))

(defconst hangul-input-K3-Sin3-2012-layout-codes
  '((#x0021 #x0000) (#x002F #x0000) (#x0023 #x0000) (#x0024 #x0000) (#x0025 #x0000) (#x0026 #x0000) (#x1110 #x0000) (#x0028 #x0000) (#x0029 #x0000) (#x002A #x0000) (#x002B #x0000) (#x002C #x0000) (#x002D #x0000) (#x002E #x0000) (#x110F #x1169) (#x0030 #x0000) (#x0031 #x0000) (#x0032 #x0000) (#x0033 #x0000) (#x0034 #x0000) (#x0035 #x0000) (#x0036 #x0000) (#x0037 #x0000) (#x0038 #x0000) (#x0039 #x0000) (#x003A #x0000) (#x1107 #x0000) (#x003C #x0000) (#x003D #x0000) (#x003E #x0000) (#x003F #x0000) (#x0040 #x0000) (#x1172 #x11B9) (#x116E #x0000) (#x1166 #x11B6) (#x1175 #x11AC) (#x1167 #x11B2) (#x1161 #x11AA) (#x1173 #x0000) (#x25A1 #x0000) (#x1174 #x0000) (#x2015 #x0000) (#x00B7 #x0000) (#x003B #x0000) (#x0022 #x0000) (#x0027 #x0000) (#x116E #x0000) (#x1169 #x0000) (#x1164 #x11B3) (#x1165 #x11B4) (#x1168 #x11AD) (#x1162 #x0000) (#x25CB #x0000) (#x1169 #x11B5) (#x1163 #x11B0) (#x116D #x11A9) (#x00D7 #x0000) (#x119E #x11B1) (#x005B #x119E) (#x005C #x0000) (#x005D #x0000) (#x005E #x0000) (#x005F #x0000) (#x0060 #x0000) (#x11BC #x11B9) (#x11BF #x0000) (#x11C2 #x11B6) (#x11BB #x11AC) (#x11B8 #x11B2) (#x11BE #x11AA) (#x11BD #x0000) (#x1102 #x0000) (#x1106 #x1174) (#x110B #x0000) (#x1100 #x0000) (#x110C #x0000) (#x1112 #x0000) (#x1109 #x0000) (#x110E #x116E) (#x1111 #x1169) (#x11BA #x11B3) (#x11C0 #x11B4) (#x11AB #x11AD) (#x11AE #x0000) (#x1103 #x0000) (#x11C1 #x11B5) (#x11AF #x11B0) (#x11A8 #x11A9) (#x1105 #x0000) (#x11B7 #x11B1) (#x007B #x0000) (#x007C #x0000) (#x007D #x0000) (#x007E #x0000)))
(defconst hangul-input-K3-Sin3-2012-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-Sin3-2012-layout-codes))

(defconst hangul-input-K3-Sin3-2015-layout-codes
  '((#x0021 #x0000) (#x002F #x0000) (#x0023 #x0000) (#x0024 #x0000) (#x0025 #x0000) (#x0026 #x0000) (#x1110 #x0000) (#x0028 #x0000) (#x0029 #x0000) (#x002A #x0000) (#x002B #x0000) (#x002C #x0000) (#x002D #x0000) (#x002E #x0000) (#x110F #x1169) (#x0030 #x0000) (#x0031 #x0000) (#x0032 #x0000) (#x0033 #x0000) (#x0034 #x0000) (#x0035 #x0000) (#x0036 #x0000) (#x0037 #x0000) (#x0038 #x0000) (#x0039 #x0000) (#x003A #x0000) (#x1107 #x0000) (#x003C #x0000) (#x003D #x0000) (#x003E #x0000) (#x003F #x0000) (#x0040 #x0000) (#x11BB #x0000) (#x11BF #x0000) (#x11BA #x0000) (#x11AF #x0000) (#x11BC #x0000) (#x11C0 #x0000) (#x11AE #x0000) (#x3008 #x0000) (#x2026 #x0000) (#x3009 #x0000) (#x00B7 #x0000) (#x003B #x0000) (#x0022 #x0000) (#x0027 #x0000) (#x116E #x0000) (#x1169 #x0000) (#x11C2 #x0000) (#x11BD #x0000) (#x11AB #x0000) (#x11C1 #x0000) (#x300B #x0000) (#x11BE #x0000) (#x11B7 #x0000) (#x11A8 #x0000) (#x300A #x0000) (#x11B8 #x0000) (#x005B #x0000) (#x005C #x0000) (#x005D #x0000) (#x005E #x0000) (#x005F #x0000) (#x0060 #x0000) (#x1163 #x0000) (#x116E #x0000) (#x1166 #x0000) (#x1175 #x0000) (#x1167 #x0000) (#x1161 #x0000) (#x1173 #x0000) (#x1102 #x0000) (#x1106 #x0000) (#x110B #x0000) (#x1100 #x0000) (#x110C #x0000) (#x1112 #x0000) (#x1109 #x0000) (#x110E #x116E) (#x1111 #x1169) (#x1164 #x0000) (#x1162 #x0000) (#x1174 #x0000) (#x1165 #x0000) (#x1103 #x0000) (#x1169 #x0000) (#x1168 #x0000) (#x116D #x0000) (#x1105 #x0000) (#x1172 #x0000) (#x007B #x0000) (#x007C #x0000) (#x007D #x0000) (#x007E #x0000)))
(defconst hangul-input-K3-Sin3-2015-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-Sin3-2015-layout-codes))

(defconst hangul-input-K3-Sin3-M-layout-codes
  '((#x0021 #x0000) (#x002F #x0000) (#x0023 #x0000) (#x0024 #x0000) (#x0025 #x0000) (#x0026 #x0000) (#x1110 #x0000) (#x0028 #x0000) (#x0029 #x0000) (#x002A #x0000) (#x002B #x0000) (#x002C #x0000) (#x002D #x0000) (#x002E #x0000) (#x110F #x1169) (#x0030 #x0000) (#x0031 #x0000) (#x0032 #x0000) (#x0033 #x0000) (#x0034 #x0000) (#x0035 #x0000) (#x0036 #x0000) (#x0037 #x0000) (#x0038 #x0000) (#x0039 #x0000) (#x003A #x0000) (#x1107 #x0000) (#x003C #x0000) (#x003D #x0000) (#x003E #x0000) (#x003F #x0000) (#x0040 #x0000) (#x11BC #x0000) (#x11BE #x0000) (#x11C2 #x0000) (#x11BB #x0000) (#x11B8 #x0000) (#x11C0 #x0000) (#x11AE #x0000) (#x300A #x0000) (#x203B #x0000) (#x300B #x0000) (#x00B7 #x0000) (#x003B #x0000) (#x0022 #x0000) (#x0027 #x0000) (#x116E #x0000) (#x1169 #x0000) (#x11BA #x0000) (#x11BD #x0000) (#x11AB #x0000) (#x11BF #x0000) (#x201D #x0000) (#x11C1 #x0000) (#x11AF #x0000) (#x11A8 #x0000) (#x201C #x0000) (#x11B7 #x0000) (#x005B #x0000) (#x005C #x0000) (#x005D #x0000) (#x005E #x0000) (#x005F #x0000) (#x0060 #x0000) (#x1172 #x0000) (#x116E #x0000) (#x1166 #x0000) (#x1175 #x0000) (#x1167 #x0000) (#x1161 #x0000) (#x1173 #x0000) (#x1102 #x0000) (#x1106 #x0000) (#x110B #x0000) (#x1100 #x0000) (#x110C #x0000) (#x1112 #x0000) (#x1109 #x0000) (#x110E #x116E) (#x1111 #x1169) (#x1164 #x0000) (#x1162 #x0000) (#x1174 #x0000) (#x1165 #x0000) (#x1103 #x0000) (#x1169 #x0000) (#x1163 #x0000) (#x116D #x0000) (#x1105 #x0000) (#x1168 #x0000) (#x007B #x0000) (#x007C #x0000) (#x007D #x0000) (#x007E #x0000)))
(defconst hangul-input-K3-Sin3-M-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-Sin3-M-layout-codes))

(defconst hangul-input-K3-Sin3-P-layout-codes
  '((#x0021 #x0000) (#x002F #x0000) (#x0023 #x0000) (#x0024 #x0000) (#x0025 #x0000) (#x0026 #x0000) (#x1110 #x0000) (#x0028 #x0000) (#x0029 #x0000) (#x002A #x0000) (#x002B #x0000) (#x002C #x0000) (#x002D #x0000) (#x002E #x0000) (#x110F #x1169) (#x0030 #x0000) (#x0031 #x0000) (#x0032 #x0000) (#x0033 #x0000) (#x0034 #x0000) (#x0035 #x0000) (#x0036 #x0000) (#x0037 #x0000) (#x0038 #x0000) (#x0039 #x0000) (#x003A #x0000) (#x1107 #x0000) (#x003C #x0000) (#x003D #x0000) (#x003E #x0000) (#x003F #x0000) (#x0040 #x0000) (#x1172 #x11AA) (#x116E #x0000) (#x1166 #x11A9) (#x1175 #x11B6) (#x1167 #x11B2) (#x1161 #x11B5) (#x1173 #x0000) (#x25A1 #x0000) (#x1173 #x0000) (#x0027 #x0000) (#x00B7 #x0000) (#x003B #x0000) (#x0022 #x0000) (#x2015 #x0000) (#x116E #x0000) (#x119E #x0000) (#x1164 #x11B3) (#x1165 #x11B4) (#x1168 #x11AD) (#x1162 #x0000) (#x25CB #x0000) (#x1169 #x11AC) (#x1163 #x11B0) (#x116D #x11B9) (#x00D7 #x0000) (#x119E #x11B1) (#x005B #x0000) (#x005C #x0000) (#x005D #x0000) (#x005E #x0000) (#x005F #x0000) (#x0060 #x0000) (#x11BC #x0000) (#x11BF #x0000) (#x11A8 #x0000) (#x11C2 #x0000) (#x11B8 #x0000) (#x11C1 #x0000) (#x11AE #x0000) (#x1102 #x0000) (#x1106 #x1173) (#x110B #x0000) (#x1100 #x0000) (#x110C #x0000) (#x1112 #x0000) (#x1109 #x0000) (#x110E #x116E) (#x1111 #x119E) (#x11BA #x0000) (#x11C0 #x0000) (#x11AB #x0000) (#x11BE #x0000) (#x1103 #x0000) (#x11BD #x0000) (#x11AF #x0000) (#x11BB #x0000) (#x1105 #x0000) (#x11B7 #x0000) (#x007B #x0000) (#x007C #x0000) (#x007D #x0000) (#x007E #x0000)))
(defconst hangul-input-K3-Sin3-P-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-Sin3-P-layout-codes))

(defconst hangul-input-K3-Sin3-Gongdong-layout-codes
  '((#x0021 #x0000) (#x0022 #x0000) (#x0023 #x0000) (#x0024 #x0000) (#x0025 #x0000) (#x0026 #x0000) (#x1110 #x0000) (#x0028 #x0000) (#x0029 #x0000) (#x002A #x0000) (#x002B #x0000) (#x002C #x116F) (#x002D #x0000) (#x002E #x116A) (#x110F #x1169) (#x0030 #x0000) (#x0031 #x0000) (#x0032 #x1171) (#x0033 #x116C) (#x0034 #x0000) (#x0035 #x0000) (#x0036 #x0000) (#x0037 #x0000) (#x0038 #x116B) (#x0039 #x1170) (#x003A #x0000) (#x1107 #x0000) (#x003C #x0000) (#x003D #x0000) (#x003E #x0000) (#x003F #x0000) (#x0040 #x0000) (#x1172 #x0000) (#x116E #x0000) (#x1166 #x0000) (#x1175 #x0000) (#x1167 #x0000) (#x1161 #x0000) (#x1173 #x0000) (#x300E #x0000) (#x1174 #x0000) (#x300F #x0000) (#x003B #x0000) (#x0027 #x0000) (#x002F #x0000) (#x00B7 #x0000) (#x116E #x0000) (#x1169 #x0000) (#x203B #x0000) (#x1162 #x0000) (#x116D #x0000) (#x1165 #x0000) (#x300B #x0000) (#x1169 #x0000) (#x1168 #x0000) (#x1163 #x0000) (#x300A #x0000) (#x1164 #x0000) (#x005B #x0000) (#x005C #x0000) (#x005D #x0000) (#x005E #x0000) (#x005F #x0000) (#x0060 #x0000) (#x11BC #x0000) (#x11BE #x0000) (#x11C2 #x0000) (#x11BB #x0000) (#x11B8 #x0000) (#x11C0 #x0000) (#x11AE #x0000) (#x1102 #x0000) (#x1106 #x1174) (#x110B #x0000) (#x1100 #x0000) (#x110C #x0000) (#x1112 #x0000) (#x1109 #x0000) (#x110E #x116E) (#x1111 #x1169) (#x11BA #x0000) (#x11BD #x0000) (#x11AB #x0000) (#x11BF #x0000) (#x1103 #x0000) (#x11C1 #x0000) (#x11AF #x0000) (#x11A8 #x0000) (#x1105 #x0000) (#x11B7 #x0000) (#x007B #x0000) (#x007C #x0000) (#x007D #x0000) (#x007E #x0000)))
(defconst hangul-input-K3-Sin3-Gongdong-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-Sin3-Gongdong-layout-codes))

(defconst hangul-input-K3-Sin3-Cham-layout-codes
  '((#x0021 #x0000) (#x0022 #x0000) (#x0023 #x0000) (#x0024 #x0000) (#x0025 #x0000) (#x0026 #x0000) (#x0027 #x0000) (#x0028 #x0000) (#x0029 #x0000) (#x002A #x0000) (#x002B #x0000) (#x002C #x0000) (#x002D #x0000) (#x002E #x116E) (#x1111 #x0000) (#x0030 #x0000) (#x0031 #x0000) (#x0032 #x0000) (#x0033 #x0000) (#x0034 #x0000) (#x0035 #x0000) (#x0036 #x0000) (#x0037 #x0000) (#x0038 #x0000) (#x0039 #x0000) (#x003A #x0000) (#x1107 #x0000) (#x003C #x0000) (#x003D #x0000) (#x003E #x0000) (#x003F #x0000) (#x0040 #x0000) (#x2018 #x0000) (#x25B3 #x11BF) (#x300A #x0000) (#x201C #x0000) (#x300E #x0000) (#x201D #x0000) (#x25CB #x0000) (#x2A09 #x0000) (#x2192 #x0000) (#x00B7 #x0000) (#x2026 #x0000) (#x002F #x0000) (#x119E #x0000) (#x001B #x0000) (#x2014 #x0000) (#x003B #x0000) (#x300C #x0000) (#x300F #x0000) (#x2019 #x0000) (#x25A1 #x0000) (#x2190 #x0000) (#x300B #x0000) (#x300D #x0000) (#x3009 #x0000) (#x203B #x0000) (#x3008 #x0000) (#x005B #x0000) (#x005C #x0000) (#x005D #x0000) (#x005E #x0000) (#x005F #x0000) (#x0060 #x0000) (#x116D #x11B7) (#x1163 #x110F) (#x1173 #x11C2) (#x1175 #x11BC) (#x1166 #x11A8) (#x1161 #x11AE) (#x1169 #x11C1) (#x1112 #x0000) (#x1103 #x0000) (#x110B #x0000) (#x1100 #x0000) (#x1109 #x0000) (#x1102 #x0000) (#x110C #x0000) (#x1105 #x1169) (#x1110 #x0000) (#x1172 #x11BB) (#x116E #x11C0) (#x1162 #x11AB) (#x1167 #x11BE) (#x1106 #x0000) (#x1165 #x11BD) (#x1174 #x11AF) (#x1164 #x11BA) (#x110E #x0000) (#x1168 #x11B8) (#x007B #x0000) (#x007C #x0000) (#x007D #x0000) (#x007E #x0000)))
(defconst hangul-input-K3-Sin3-Cham-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-Sin3-Cham-layout-codes))

(defconst hangul-input-K3-LGG-OH-r-capslock-layout-codes
  '((#x2015 #x0000) (#x0027 #x0000) (#x0028 #x0000) (#x0029 #x0000) (#x1163 #x0000) (#x11B8 #x0000) (#x0022 #x0000) (#x0038 #x0000) (#x0039 #x0000) (#x0037 #x0000) (#x003D #x0000) (#x00B7 #x0000) (#x005F #x0000) (#x003A #x0000) (#x003F #x0000) (#xFFE6 #x0000) (#x2026 #x0000) (#x00D7 #x0000) (#x25CB #x0000) (#x25A1 #x0000) (#x1163 #x0000) (#x1174 #x0000) (#x1168 #x0000) (#x0026 #x0000) (#x002A #x0000) (#x0033 #x0000) (#x0023 #x0000) (#x0030 #x0000) (#x002B #x0000) (#x003B #x0000) (#x002F #x0000) (#x203B #x0000) (#x300C #x0000) (#x1106 #x0000) (#x1102 #x0000) (#x1100 #x0000) (#x110C #x0000) (#x110B #x0000) (#x1107 #x0000) (#x11AB #x0000) (#x0034 #x0000) (#x11BC #x0000) (#x0031 #x0000) (#x0032 #x0000) (#x11BB #x0000) (#x11B7 #x0000) (#x0035 #x0000) (#x0036 #x0000) (#x3008 #x0000) (#x1109 #x0000) (#x002C #x0000) (#x1105 #x0000) (#x11A8 #x0000) (#x1103 #x0000) (#x3009 #x0000) (#x002E #x0000) (#x11AF #x0000) (#x300D #x0000) (#x007B #x0000) (#x007C #x0000) (#x007D #x0000) (#x11BA #x0000) (#x002D #x0000) (#x007E #x0000) (#x300E #x0000) (#x1169 #x0000) (#x1172 #x0000) (#x1100 #x0000) (#x116E #x0000) (#x110B #x0000) (#x1161 #x0000) (#x1175 #x0000) (#x0024 #x0000) (#x1173 #x0000) (#x0021 #x0000) (#x0040 #x0000) (#x116E #x0000) (#x1162 #x0000) (#x0025 #x0000) (#x005E #x0000) (#x300A #x0000) (#x1169 #x0000) (#x003C #x0000) (#x1165 #x0000) (#x1166 #x0000) (#x116D #x0000) (#x300B #x0000) (#x003E #x0000) (#x1167 #x0000) (#x300F #x0000) (#x005B #x0000) (#x005C #x0000) (#x005D #x0000) (#x0060 #x0000)))
(defconst hangul-input-K3-LGG-OH-r-capslock-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-LGG-OH-r-capslock-layout-codes))

(defconst hangul-input-K3-LGG-OH-l-capslock-layout-codes
  '((#x0037 #x0000) (#x0027 #x0000) (#x0039 #x0000) (#x11B8 #x0000) (#x11BA #x0000) (#x0028 #x0000) (#x0022 #x0000) (#x203B #x0000) (#x2015 #x0000) (#x0029 #x0000) (#x003D #x0000) (#x1172 #x0000) (#x005F #x0000) (#x300F #x0000) (#x003F #x0000) (#x2026 #x0000) (#x0026 #x0000) (#x002A #x0000) (#xFFE6 #x0000) (#x1168 #x0000) (#x1174 #x0000) (#x1163 #x0000) (#x25CB #x0000) (#x25A1 #x0000) (#x00D7 #x0000) (#x003B #x0000) (#x003A #x0000) (#x1172 #x0000) (#x002B #x0000) (#x300D #x0000) (#x002F #x0000) (#x0038 #x0000) (#x0031 #x0000) (#x11B7 #x0000) (#x002E #x0000) (#x0033 #x0000) (#x0036 #x0000) (#x11BC #x0000) (#x11AB #x0000) (#x1107 #x0000) (#x110C #x0000) (#x110B #x0000) (#x1100 #x0000) (#x300C #x0000) (#x1103 #x0000) (#x1106 #x0000) (#x3008 #x0000) (#x3009 #x0000) (#x0034 #x0000) (#x11A8 #x0000) (#x0032 #x0000) (#x11AF #x0000) (#x1109 #x0000) (#x11BB #x0000) (#x0035 #x0000) (#x002C #x0000) (#x1105 #x0000) (#x0030 #x0000) (#x007B #x0000) (#x007C #x0000) (#x007D #x0000) (#x1163 #x0000) (#x002D #x0000) (#x007E #x0000) (#x0021 #x0000) (#x1162 #x0000) (#x003E #x0000) (#x0023 #x0000) (#x005E #x0000) (#x1173 #x0000) (#x1175 #x0000) (#x1161 #x0000) (#x116E #x0000) (#x110B #x0000) (#x1100 #x0000) (#x300E #x0000) (#x116D #x0000) (#x1169 #x0000) (#x300A #x0000) (#x300B #x0000) (#x0024 #x0000) (#x1166 #x0000) (#x0040 #x0000) (#x1167 #x0000) (#x1169 #x0000) (#x116E #x0000) (#x0025 #x0000) (#x003C #x0000) (#x1165 #x0000) (#x00B7 #x0000) (#x005B #x0000) (#x005C #x0000) (#x005D #x0000) (#x0060 #x0000)))
(defconst hangul-input-K3-LGG-OH-l-capslock-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-LGG-OH-l-capslock-layout-codes))

(defconst hangul-input-K3-LGG-OH-ohk-capslock-layout-codes
  '((#x007B #x0000) (#x0000 #x0000) (#x007E #x0000) (#x003C #x0000) (#x003E #x0000) (#x0000 #x0000) (#x0000 #x0000) (#x0000 #x0000) (#x0000 #x0000) (#x0000 #x0000) (#x0000 #x0000) (#x0000 #x0000) (#x0000 #x0000) (#x0000 #x0000) (#x0000 #x0000) (#x0000 #x0000) (#x005B #x0000) (#x005D #x0000) (#x0060 #x0000) (#x002E #x0000) (#x002C #x0000) (#x000D #x0000) (#x0000 #x0000) (#x0000 #x0000) (#x0000 #x0000) (#x0000 #x0000) (#x0000 #x0000) (#x0000 #x0000) (#x0000 #x0000) (#x0000 #x0000) (#x0000 #x0000) (#x007D #x0000) (#x005F #x0000) (#x003A #x0000) (#x0040 #x0000) (#x0025 #x0000) (#x002A #x0000) (#x005E #x0000) (#x0022 #x0000) (#x0000 #x0000) (#x0000 #x0000) (#x0000 #x0000) (#x0000 #x0000) (#x0000 #x0000) (#x0000 #x0000) (#x0000 #x0000) (#x0000 #x0000) (#x0000 #x0000) (#x005C #x0000) (#x0028 #x0000) (#x0024 #x0000) (#x0029 #x0000) (#x0000 #x0000) (#x0023 #x0000) (#x0026 #x0000) (#x007C #x0000) (#x0000 #x0000) (#x002B #x0000) (#x0000 #x0000) (#x0000 #x0000) (#x0000 #x0000) (#x000D #x0000) (#x0000 #x0000) (#x0008 #x0000) (#x002D #x0000) (#x003B #x0000) (#x0032 #x0000) (#x0035 #x0000) (#x0038 #x0000) (#x0036 #x0000) (#x0027 #x0000) (#x0000 #x0000) (#x0000 #x0000) (#x0000 #x0000) (#x0000 #x0000) (#x0000 #x0000) (#x0000 #x0000) (#x0000 #x0000) (#x0000 #x0000) (#x0000 #x0000) (#x002F #x0000) (#x0039 #x0000) (#x0034 #x0000) (#x0030 #x0000) (#x0000 #x0000) (#x0033 #x0000) (#x0037 #x0000) (#x0031 #x0000) (#x0000 #x0000) (#x003D #x0000) (#x0000 #x0000) (#x0000 #x0000) (#x0000 #x0000) (#x0008 #x0000)))
(defconst hangul-input-K3-LGG-OH-ohk-capslock-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-LGG-OH-ohk-capslock-layout-codes))

(defconst hangul-input-K3-2012y-extended-hangeul-layout-codes
  '(((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#xD7C2 #x0000) (#x0000 #x0000)) ((#xD7C3 #x0000) (#x0000 #x0000)) ((#x1199 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x113C #x113D) (#x113E #x113F)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#xD7BE #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x11F0 #x11EE)) ((#x119B #x0000) (#x1195 #x0000)) ((#x1168 #x0000) (#xD7BB #x0000)) ((#xD7C4 #x0000) (#x1174 #x0000)) ((#xD7BF #x0000) (#x119E #x11A2)) ((#x1198 #x0000) (#xD7B9 #x0000)) ((#x119C #x0000) (#x1196 #x0000)) ((#x0000 #x0000) (#x1159 #xA97C)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x114C #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x114E #x114F) (#x1150 #x1151)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x1140 #x0000)) ((#x1154 #x0000) (#x1155 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x11EB #x0000)) ((#x0000 #x0000) (#xD7BA #x0000)) ((#x0000 #x0000) (#x11F9 #x0000)) ((#x1164 #xD7BE) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x119A #x0000) (#xD7BC #x0000)) ((#x0000 #x0000) (#xD7DD #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x111B #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000)) ((#x0000 #x0000) (#x0000 #x0000))))
(defconst hangul-input-K3-2012y-extended-hangeul-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-2012y-extended-hangeul-layout-codes))

(defconst hangul-input-K3-2011-extended-sign-layout-codes
  '((0 0 0) (#x266A #x266C 0) (0 0 0) (#xFFE0 0 0) (0 0 0) (0 0 0) (#x326B #x2030 #x2031) (0 0 0) (0 0 0) (0 0 0) (#x2640 0 0) (#x3001 #x3008 #x2266) (#x3010 #x3014 #x2601) (#x3002 #x3009 #x2267) (#x2026 #x203B #x2504) (#x326A #x300D 0) (#x3BC #x2122 0) (#xB2 #x2109 0) (#xB3 #x2103 0) (#xFFE6 #xFFE5 0) (#x20AC #xFFE1 0) (#x327E #x2702 0) (#xA7 #x300E 0) (0 #x300F 0) (0 #x300C 0) (#x2463 #x246D #x3254) (#x3265 #x2463 #x246D) (0 0 0) (#x3011 #x3015 #x2603) (0 0 0) (0 0 0) (0 0 0) (0 0 0) (0 0 0) (0 0 0) (0 0 0) (#x2715 0 0) (0 0 0) (#xA6 #x2506 0) (#x2469 #x2473 #x325A) (#x2466 #x2470 #x3257) (#x2460 #x246A #x3251) (#x2461 #x246B #x3252) (#x2462 #x246C #x3253) (#x201D #x2019 0) (#x201C #x2018 0) (#x2467 #x2471 #x3258) (#x2468 #x2472 #x3259) (#x2199 #x2196 #x261F) (#xB4 0 0) (0 0 0) (0 0 #x2610) (#x2465 #x246F #x3256) (0 0 0) (#x2198 #x2197 #x261D) (0 0 0) (#x2464 #x246E #x3255) (0 0 0) (#x7B #xB1 #x2600) (#x2260 #x2252 #xB6) (#x7D #xF7 #x2602) (#x321C 0 0) (#x2642 0 0) (#xA9 #xAE #x2117) (#x25C7 #x25C8 #x25C6) (#x2D0 #x25C1 #x25C0) (#xB0 #x260E #x2668) (#x25CB #x25C9 #x25CF) (#xD7 #x2194 #x2195) (#x2015 #x25B3 #x25B2) (#x7C #x25BD #x25BC) (#x3261 #x2469 #x2473) (#x3264 #x2466 #x2470) (#x3267 #x2460 #x246A) (#x3260 #x2461 #x246B) (#x3268 #x2462 #x246C) (#x326D #x300B 0) (#x3266 #x300A 0) (#x3269 #x2467 #x2471) (#x326C #x2468 #x2472) (#x2190 #x2193 #x261C) (#x60 #x2022 #x25E6) (#x25A1 #x25A3 #x25A0) (#x3003 #x2713 #x2611) (#x3262 #x2465 #x246F) (0 #x25B7 #x25B6) (#x2192 #x2191 #x261E) (#x2032 #x2606 #x2605) (#x3263 #x2464 #x246E) (#x2033 #x2661 #x2665) (0 0 0) (0 0 0) (#xF7 0 0) (#x327F 0 0)))
(defconst hangul-input-K3-2011-extended-sign-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-2011-extended-sign-layout-codes))

(defconst hangul-input-K3-2012-extended-sign-layout-codes
  '((0 0 0) (#x266A #x266C 0) (0 0 0) (#xFFE0 0 0) (8240 8241 0) (0 0 0) (#x326B #xF7 0) (0 0 0) (0 0 0) (0 0 0) (0 0 0) (#x3001 #x3008 #x2266) (#xB1 #x2642 #x2601) (#x3002 #x3009 #x2267) (#x2026 #x203B #x2504) (#x326A #x300D 0) (#x3BC #x2122 0) (#xB2 #x2109 0) (#xB3 #x2103 0) (#xFFE6 #xFFE5 #x4B0) (#x20AC #xFFE1 0) (#x327E #x2702 0) (#xA7 #x300E 0) (0 #x300F 0) (0 #x300C 0) (#x2463 #x246D #x3254) (#x3265 #x2463 #x246D) (0 #x2640 0) (#x2260 0 #x2603) (0 0 0) (0 0 0) (0 0 0) (0 0 0) (0 0 0) (0 0 0) (0 0 0) (#x2715 0 0) (0 0 0) (#xA6 #x2506 0) (#x2469 #x2473 #x325A) (#x2466 #x2470 #x3257) (#x2460 #x246A #x3251) (#x2461 #x246B #x3252) (#x2462 #x246C #x3253) (#x201D #x2019 0) (#x201C #x2018 0) (#x2467 #x2471 #x3258) (#x2468 #x2472 #x3259) (#x2199 #x2196 #x261F) (0 0 0) (0 0 0) (0 0 #x2610) (#x2465 #x246F #x3256) (0 0 0) (#x2198 #x2197 #x261D) (0 0 0) (#x2464 #x246E #x3255) (0 0 0) (#x3010 #x3014 #x2600) (#x2252 #xB6 0) (#x3011 #x3015 #x2602) (#x321C 0 0) (0 0 0) (#xA9 #xAE #x2117) (#x25C7 #x25C8 #x25C6) (#x2D0 #x25C1 #x25C0) (#xB0 #x260E #x2668) (#x25CB #x25C9 #x25CF) (#xD7 #x2194 #x2195) (#xB7 #x25B3 #x25B2) (#x2015 #x25BD #x25BC) (#x3261 #x2469 #x2473) (#x3264 #x2466 #x2470) (#x3267 #x2460 #x246A) (#x3260 #x2461 #x246B) (#x3268 #x2462 #x246C) (#x326D #x300B 0) (#x3266 #x300A 0) (#x3269 #x2467 #x2471) (#x326C #x2468 #x2472) (#x2190 #x2193 #x261C) (#xB4 #x2022 #x25E6) (#x25A1 #x25A3 #x25A0) (#x3003 #x2713 #x2611) (#x3262 #x2465 #x246F) (0 #x25B7 #x25B6) (#x2192 #x2191 #x261E) (#x2032 #x2606 #x2605) (#x3263 #x2464 #x246E) (#x2033 #x2661 #x2665) (0 0 0) (0 0 0) (0 0 0) (#x327F 0 0)))
(defconst hangul-input-K3-2012-extended-sign-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-2012-extended-sign-layout-codes))

(defconst hangul-input-K3-2011y-extended-sign-layout-codes
  '(((#x2921 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x266A #x266C #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#xFE35 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#xFE36 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x326B #x3279 #x0000) (#x2030 #x2031 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x3001 #x0000 #x0000) (#x2266 #x226A #x0000)) ((#x2642 #x2600 #x2601) (#x0000 #x0000 #x0000)) ((#x3002 #x0000 #x0000) (#x2267 #x226B #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x326A #x3278 #x0000) (#x2713 #x2611 #x2610)) ((#x2195 #x21C5 #x21F3) (#x03BC #x0000 #x0000)) ((#x2194 #x21C4 #x2B04) (#x2109 #x0000 #x0000)) ((#xFFE5 #x04B0 #x0000) (#x2103 #x0000 #x0000)) ((#xFFE6 #x0000 #x0000) (#xFFE0 #x0000 #x0000)) ((#x20AC #xFFE1 #x0000) (#x0000 #x0000 #x0000)) ((#x327E #x321C #x327F) (#x2702 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x2084 #x0000 #x0000) (#x2074 #x0000 #x0000)) ((#x3265 #x3273 #x0000) (#x2463 #x246D #x3254 #x325E #x32B9)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x2640 #x2602 #x2603) (#x2260 #x2245 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x2922 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#xFE40 #xFE3E #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#xFE41 #xFE43 #x0000)) ((#x0000 #x0000 #x0000) (#xFE42 #xFE44 #x0000)) ((#x2080 #x0000 #x0000) (#x2070 #x0000 #x0000)) ((#x2087 #x0000 #x0000) (#x2077 #x0000 #x0000)) ((#x2081 #x0000 #x0000) (#x00B9 #x0000 #x0000)) ((#x2082 #x0000 #x0000) (#x00B2 #x33A1 #x0000)) ((#x2083 #x0000 #x0000) (#x00B3 #x33A5 #x0000)) ((#x2019 #x201D #x0000) (#x0000 #x0000 #x0000)) ((#x2018 #x201C #x0000) (#x0000 #x0000 #x0000)) ((#x2088 #x0000 #x0000) (#x2078 #x0000 #x0000)) ((#x2089 #x0000 #x0000) (#x2079 #x0000 #x0000)) ((#x2199 #x21B2 #x2B10) (#x2196 #x21B0 #x2B11)) ((#x0000 #x0000 #x0000) (#xFE3B #xFE39 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#xFE38 #xFE3C #xFE3A)) ((#x2086 #x0000 #x0000) (#x2076 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#xFE3F #xFE3D #x0000)) ((#x2198 #x21B3 #x2B0E) (#x2197 #x21B1 #x2B0F)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x2085 #x0000 #x0000) (#x2075 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x2022 #x25B3 #x25B2) (#x00B1 #x25B7 #x25B6)) ((#x00B6 #x23CE #x0000) (#x2252 #x2248 #x0000)) ((#x2025 #x25BD #x25BC) (#x00F7 #x25C1 #x25C0)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x00A9 #x00AE #x2117) (#x2122 #x0000 #x0000)) ((#x2026 #x2504 #x0000) (#x25C7 #x25C8 #x25C6)) ((#x00A7 #x0000 #x0000) (#x3009 #x300B #x0000)) ((#x00B0 #x0000 #x0000) (#x260E #x2668 #x0000)) ((#x302E #x0000 #x0000) (#x25CB #x25C9 #x25CF)) ((#x00D7 #x2715 #x0000) (#x203B #x327C #x327D)) ((#x2015 #x00AF #xFFE3) (#x300C #x300E #x0000)) ((#x007C #x00A6 #x2506) (#x300D #x300F #x0000)) ((#x3261 #x326F #x0000) (#x2469 #x2473 #x325A #x32B5 #x32BF)) ((#x3264 #x3272 #x0000) (#x2466 #x2470 #x3257 #x32B2 #x32BC)) ((#x3267 #x3275 #x0000) (#x2460 #x246A #x3251 #x325B #x32B6)) ((#x3260 #x326E #x0000) (#x2461 #x246B #x3252 #x325C #x32B7)) ((#x3268 #x3276 #x0000) (#x2462 #x246C #x3253 #x325D #x32B8)) ((#x326D #x327B #x0000) (#x2234 #x2235 #x2261)) ((#x3266 #x3274 #x0000) (#x221E #x221D #x0000)) ((#x3269 #x3277 #x0000) (#x2467 #x2471 #x3258 #x32B3 #x32BD)) ((#x326C #x327A #x0000) (#x2468 #x2472 #x3259 #x32B4 #x32BE)) ((#x2190 #x261C #x21E6) (#x2193 #x261F #x21E9)) ((#x0060 #x00B4 #x0000) (#x007B #x3010 #x3014)) ((#x302F #x0000 #x0000) (#x25A1 #x25A3 #x25A0)) ((#x3003 #x0000 #x0000) (#x3011 #x3015 #x0000)) ((#x3262 #x3270 #x0000) (#x2465 #x246F #x3256 #x32B1 #x32BB)) ((#x02D0 #x0000 #x0000) (#x3008 #x300A #x0000)) ((#x2192 #x261E #x21E8) (#x2191 #x261D #x21E7)) ((#x2032 #x0000 #x0000) (#x2606 #x2605 #x0000)) ((#x3263 #x3271 #x0000) (#x2464 #x246E #x3255 #x325F #x32BA)) ((#x2033 #x0000 #x0000) (#x2661 #x2665 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x00A6 #x2506 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000))))
(defconst hangul-input-K3-2011y-extended-sign-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-2011y-extended-sign-layout-codes))

(defconst hangul-input-K3-2012y-extended-sign-layout-codes
  '(((#x2921 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x266A #x266C #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#xFE35 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#xFE36 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x326B #x3279 #x0000) (#x00F7 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x3001 #x0000 #x0000) (#x2266 #x226A #x0000)) ((#x2642 #x2600 #x2601) (#x00B1 #x002D #x0000)) ((#x3002 #x0000 #x0000) (#x2267 #x226B #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x326A #x3278 #x0000) (#x2713 #x2611 #x2610)) ((#x2195 #x21C5 #x21F3) (#x03BC #x0000 #x0000)) ((#x2194 #x21C4 #x2B04) (#x2109 #x0000 #x0000)) ((#xFFE5 #x04B0 #x0000) (#x2103 #x0000 #x0000)) ((#xFFE6 #x0000 #x0000) (#xFFE0 #x0000 #x0000)) ((#x20AC #xFFE1 #x0000) (#x2030 #x2031 #x0000)) ((#x327E #x321C #x327F) (#x2702 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x2084 #x0000 #x0000) (#x2074 #x0000 #x0000)) ((#x3265 #x3273 #x0000) (#x2463 #x246D #x3254 #x325E #x32B9)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x2640 #x2602 #x2603) (#x2260 #x2245 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x2922 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#xFE40 #xFE3E #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#xFE41 #xFE43 #x0000)) ((#x0000 #x0000 #x0000) (#xFE42 #xFE44 #x0000)) ((#x2080 #x0000 #x0000) (#x2070 #x0000 #x0000)) ((#x2087 #x0000 #x0000) (#x2077 #x0000 #x0000)) ((#x2081 #x0000 #x0000) (#x00B9 #x0000 #x0000)) ((#x2082 #x0000 #x0000) (#x00B2 #x33A1 #x0000)) ((#x2083 #x0000 #x0000) (#x00B3 #x33A5 #x0000)) ((#x2019 #x201D #x0000) (#x0000 #x0000 #x0000)) ((#x2018 #x201C #x0000) (#x0000 #x0000 #x0000)) ((#x2088 #x0000 #x0000) (#x2078 #x0000 #x0000)) ((#x2089 #x0000 #x0000) (#x2079 #x0000 #x0000)) ((#x2199 #x21B2 #x2B10) (#x2196 #x21B0 #x2B11)) ((#x0000 #x0000 #x0000) (#xFE3B #xFE39 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#xFE3C #xFE3A #x0000)) ((#x2086 #x0000 #x0000) (#x2076 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#xFE3F #xFE3D #x0000)) ((#x2198 #x21B3 #x2B0E) (#x2197 #x21B1 #x2B0F)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x2085 #x0000 #x0000) (#x2075 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x25B3 #x25B2 #x0000) (#x25B7 #x25B6 #x0000)) ((#x00B6 #x23CE #x0000) (#x2252 #x2248 #x0000)) ((#x25BD #x25BC #x0000) (#x25C1 #x25C0 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x00A9 #x00AE #x2117) (#x2122 #x0000 #x0000)) ((#x2026 #x2504 #x0000) (#x25C7 #x25C8 #x25C6)) ((#x00A7 #x0000 #x0000) (#x3009 #x300B #x0000)) ((#x00B0 #x0000 #x0000) (#x260E #x2668 #x0000)) ((#x302E #x0000 #x0000) (#x25CB #x25C9 #x25CF)) ((#x00D7 #x2715 #x0000) (#x203B #x327C #x327D)) ((#x00B7 #x2022 #x25E6) (#x300C #x300E #x0000)) ((#x2015 #x00AF #xFFE3) (#x300D #x300F #x0000)) ((#x3261 #x326F #x0000) (#x2469 #x2473 #x325A #x32B5 #x32BF)) ((#x3264 #x3272 #x0000) (#x2466 #x2470 #x3257 #x32B2 #x32BC)) ((#x3267 #x3275 #x0000) (#x2460 #x246A #x3251 #x325B #x32B6)) ((#x3260 #x326E #x0000) (#x2461 #x246B #x3252 #x325C #x32B7)) ((#x3268 #x3276 #x0000) (#x2462 #x246C #x3253 #x325D #x32B8)) ((#x326D #x327B #x0000) (#x2234 #x2235 #x2261)) ((#x3266 #x3274 #x0000) (#x221E #x221D #x0000)) ((#x3269 #x3277 #x0000) (#x2467 #x2471 #x3258 #x32B3 #x32BD)) ((#x326C #x327A #x0000) (#x2468 #x2472 #x3259 #x32B4 #x32BE)) ((#x2190 #x261C #x21E6) (#x2193 #x261F #x21E9)) ((#x00B4 #x0000 #x0000) (#x3010 #x3014 #x0000)) ((#x302F #x0000 #x0000) (#x25A1 #x25A3 #x25A0)) ((#x3003 #x0000 #x0000) (#x3011 #x3015 #x0000)) ((#x3262 #x3270 #x0000) (#x2465 #x246F #x3256 #x32B1 #x32BB)) ((#x02D0 #x0000 #x0000) (#x3008 #x300A #x0000)) ((#x2192 #x261E #x21E8) (#x2191 #x261D #x21E7)) ((#x2032 #x0000 #x0000) (#x2606 #x2605 #x0000)) ((#x3263 #x3271 #x0000) (#x2464 #x246E #x3255 #x325F #x32BA)) ((#x2033 #x0000 #x0000) (#x2661 #x2665 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x00A6 #x2506 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000))))
(defconst hangul-input-K3-2012y-extended-sign-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-2012y-extended-sign-layout-codes))

(defconst hangul-input-K3-P3-extended-sign-layout-codes
  '(((#x2921 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x2019 #x201D #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#xFE35 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#xFE36 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x326B #x3279 #x0000) (#x221E #x221D #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x3001 #x0000 #x0000) (#x2461 #x246B #x3252 #x325C #x32B7)) ((#x2642 #x2600 #x2601) (#x00B1 #x002D #x0000)) ((#x3002 #x0000 #x0000) (#x2462 #x246C #x3253 #x325D #x32B8)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x326A #x3278 #x0000) (#x2713 #x2611 #x2610)) ((#x2195 #x21C5 #x21F3) (#x03BC #x0000 #x0000)) ((#x2194 #x21C4 #x2B04) (#x2109 #x0000 #x0000)) ((#xFFE5 #x04B0 #x0000) (#x2103 #x0000 #x0000)) ((#xFFE6 #x0000 #x0000) (#xFFE0 #x0000 #x0000)) ((#x20AC #xFFE1 #x0000) (#x2030 #x2031 #x0000)) ((#x327E #x321C #x327F) (#x2702 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x266A #x266C #x0000) (#x0000 #x0000 #x0000)) ((#x3265 #x3273 #x0000) (#x2234 #x2235 #x2261)) ((#x2082 #x0000 #x0000) (#x00B2 #x33A1 #x0000)) ((#x2640 #x2602 #x2603) (#x2260 #x2245 #x0000)) ((#x2083 #x0000 #x0000) (#x00B3 #x33A5 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x2922 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x2267 #x226B #x0000) (#xFE40 #xFE3E #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#xFE41 #xFE43 #x0000)) ((#x2266 #x226A #x0000) (#xFE42 #xFE44 #x0000)) ((#x2018 #x201C #x0000) (#x0000 #x0000 #x0000)) ((#x2088 #x0000 #x0000) (#x2078 #x0000 #x0000)) ((#x2084 #x0000 #x0000) (#x2074 #x0000 #x0000)) ((#x2085 #x0000 #x0000) (#x2075 #x0000 #x0000)) ((#x2086 #x0000 #x0000) (#x2076 #x0000 #x0000)) ((#x2081 #x0000 #x0000) (#x00B9 #x0000 #x0000)) ((#x2080 #x0000 #x0000) (#x2070 #x0000 #x0000)) ((#x2089 #x0000 #x0000) (#x2079 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x2199 #x21B2 #x2B10) (#x2196 #x21B0 #x2B11)) ((#x0000 #x0000 #x0000) (#xFE3B #xFE39 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#xFE3C #xFE3A #x0000)) ((#x2087 #x0000 #x0000) (#x2077 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#xFE3F #xFE3D #x0000)) ((#x2198 #x21B3 #x2B0E) (#x2197 #x21B1 #x2B0F)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x25B3 #x25B2 #x0000) (#x25B7 #x25B6 #x0000)) ((#x00B6 #x23CE #x0000) (#x2252 #x2248 #x0000)) ((#x25BD #x25BC #x0000) (#x25C1 #x25C0 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x00A9 #x00AE #x2117) (#x2122 #x0000 #x0000)) ((#x2026 #x2504 #x0000) (#x25C7 #x25C8 #x25C6)) ((#x00A7 #x0000 #x0000) (#x3009 #x300B #x0000)) ((#x00B0 #x0000 #x0000) (#x260E #x2668 #x0000)) ((#x302E #x0000 #x0000) (#x25CB #x25C9 #x25CF)) ((#x00D7 #x2715 #x0000) (#x203B #x327C #x327D)) ((#x00B7 #x2022 #x25E6) (#x300C #x300E #x0000)) ((#x2015 #x00AF #xFFE3) (#x300D #x300F #x0000)) ((#x3261 #x326F #x0000) (#x0000 #x0000 #x0000)) ((#x3264 #x3272 #x0000) (#x2467 #x2471 #x3258 #x32B3 #x32BD)) ((#x3267 #x3275 #x0000) (#x2463 #x246D #x3254 #x325E #x32B9)) ((#x3260 #x326E #x0000) (#x2464 #x246E #x3255 #x325F #x32BA)) ((#x3268 #x3276 #x0000) (#x2465 #x246F #x3256 #x32B1 #x32BB)) ((#x326D #x327B #x0000) (#x2460 #x246A #x3251 #x325B #x32B6)) ((#x3266 #x3274 #x0000) (#x2469 #x2473 #x325A #x32B5 #x32BF)) ((#x3269 #x3277 #x0000) (#x2468 #x2472 #x3259 #x32B4 #x32BE)) ((#x326C #x327A #x0000) (#x0000 #x0000 #x0000)) ((#x2190 #x261C #x21E6) (#x2193 #x261F #x21E9)) ((#x00B4 #x0000 #x0000) (#x3010 #x3014 #x0000)) ((#x302F #x0000 #x0000) (#x25A1 #x25A3 #x25A0)) ((#x3003 #x0000 #x0000) (#x3011 #x3015 #x0000)) ((#x3262 #x3270 #x0000) (#x2466 #x2470 #x3257 #x32B2 #x32BC)) ((#x02D0 #x0000 #x0000) (#x3008 #x300A #x0000)) ((#x2192 #x261E #x21E8) (#x2191 #x261D #x21E7)) ((#x2032 #x0000 #x0000) (#x2606 #x2605 #x0000)) ((#x3263 #x3271 #x0000) (#x00F7 #x0000 #x0000)) ((#x2033 #x0000 #x0000) (#x2661 #x2665 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x00A6 #x2506 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000)) ((#x0000 #x0000 #x0000) (#x0000 #x0000 #x0000))))
(defconst hangul-input-K3-P3-extended-sign-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-P3-extended-sign-layout-codes))

(defconst hangul-input-K3-Anmatae-layout-codes
  '(#x0021 #x0022 #x0023 #x0024 #x0025 #x0026 #x002E #x0028 #x0029 #x002A #x002B #x11B7 #x002D #x11AF #x11C2 #x0030 #x0031 #x0032 #x0033 #x0034 #x0035 #x0036 #x0037 #x0038 #x0039 #x003A #x116E #x003C #x003D #x003E #x11F9 #x0040 #x1107 #x11f0 #x11B8 #x1103 #x1102 #x1100 #x114C #x1165 #x002F #x119E #x1175 #x1169 #x11AB #x11EB #x005B #x005D #x1106 #x1105 #x110C #x1159 #x0027 #x11A8 #x1140 #x11AE #x003B #x11BD #x002C #x005C #x003F #x005E #x005F #x0060 #x1107 #x11BC #x11B8 #x1103 #x1102 #x1100 #x110B #x1165 #x1173 #x1161 #x1175 #x1169 #x11AB #x11BA #x116D #x1172 #x1106 #x1105 #x110C #x1112 #x1163 #x11A8 #x1109 #x11AE #x1167 #x11BD #x007B #x007C #x007D #x007E))
(defconst hangul-input-K3-Anmatae-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-Anmatae-layout-codes))

(defconst hangul-input-K3-Semoe-2014-layout-codes
  '(#x0021 #x0022 #x0023 #x0024 #x0025 #x0026 #x1169 #x0028 #x0029 #x002A #x002B #x002C #x002D #x002E #x002F #x0030 #x11B9 #x11AE #x11B8 #x116D #x1163 #x119E #x11A2 #x0038 #x0039 #x0034 #x11BB #x003C #x003D #x003E #x003F #x0040 #x2606 #x003B #x300C #x25B2 #x2192 #x00B7 #x003A #x0030 #x0037 #x0031 #x0032 #x0033 #x0022 #x0027 #x0038 #x0039 #x2661 #x2194 #x25BD #x203B #x0036 #x300D #x2190 #x25CE #x0035 #x25A1 #x005B #x005C #x005D #x005E #x005F #x0060 #x11BC #x1166 #x116E #x1175 #x11AF #x1161 #x1173 #x1102 #x1106 #x110B #x1100 #x110C #x1112 #x1109 #x1107 #x116E #x11C2 #x1165 #x11AB #x1167 #x1103 #x1169 #x11BA #x11A8 #x1105 #x11B7 #x007B #x007C #x007D #x007E))
(defconst hangul-input-K3-Semoe-2014-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-Semoe-2014-layout-codes))

(defconst hangul-input-K3-Semoe-2015-layout-codes
  '(#x0021 #x0022 #x0023 #x0024 #x0025 #x0026 #x116E #x0028 #x0029 #x002A #x002B #x002C #x002D #x002E #x002F #x0030 #x0031 #x0032 #x0033 #x0034 #x0035 #x0036 #x0037 #x0038 #x0039 #x003A #x11BB #x003C #x003D #x003E #x003F #x0040 #x2190 #x0027 #x300C #x2192 #x2661 #x25CB #x00D7 #x3008 #x2026 #x3009 #x00B7 #x003B #x300F #x300E #x25B3 #x25BD #x2194 #x2606 #x2193 #x203B #x300B #x300D #x2191 #x25CE #x300A #x25A1 #x005B #x005C #x005D #x005E #x005F #x0060 #x11BC #x116E #x1166 #x1175 #x11AF #x1161 #x1173 #x1109 #x1103 #x110B #x1100 #x110C #x1105 #x1112 #x1107 #x1169 #x11BA #x1165 #x11AB #x1167 #x1102 #x1169 #x11B8 #x11A8 #x1106 #x11B7 #x007B #x007C #x007D #x007E))
(defconst hangul-input-K3-Semoe-2015-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-Semoe-2015-layout-codes))

(defconst hangul-input-K3-Semoe-2016-layout-codes
  '(#x0021 #x0022 #x0023 #x0024 #x0025 #x0026 #x005B #x0028 #x0029 #x002A #x002B #x002C #x002D #x002E #x002F #x0030 #x0031 #x0032 #x0033 #x0034 #x0035 #x0036 #x0037 #x0038 #x0039 #x003A #x11BB #x003C #x003D #x003E #x003F #x0040 #x2190 #x00B0 #x300C #x2192 #x2661 #x25CB #x00D7 #x00B7 #x2015 -100 #x0027 #x003B #x300F #x300E #x25B3 #x25BD #x2194 #x2606 #x2193 #x203B #x3009 #x300D #x2191 #x25CE #x3008 #x25A1 #x1169 #x005C #x005D #x005E #x005F #x0060 #x11BC #x116E #x1166 #x1175 #x11AF #x1161 #x1173 #x1112 #x1103 #x110B #x1100 #x110C #x1105 #x1109 #x1107 #x116E #x11BA #x1165 #x11AB #x1167 #x1102 #x1169 #x11B8 #x11A8 #x1106 #x11B7 #x007B #x007C #x007D #x007E))
(defconst hangul-input-K3-Semoe-2016-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-Semoe-2016-layout-codes))

(defconst hangul-input-K3-Semoe-2017-layout-codes
  '(#x0021 #x0022 #x0023 #x0024 #x0025 #x0026 #x002C #x0028 #x0029 #x002A #x002B #x002E #x002D #x1169 #x002F #x0030 #x0031 #x0032 #x0033 #x0034 #x0035 #x0036 #x0037 #x0038 #x0039 #x003A #x11BB #x003C #x003D #x003E #x003F #x0040 #x2190 #x00B0 #x300C #x2192 #x2661 #x25CB #x00D7 #x00B7 #x2015 #x0000 #x0027 #x003B #x300F #x300E #x25B3 #x25BD #x2194 #x2606 #x2193 #x203B #x3009 #x300D #x2191 #x25CE #x3008 #x25A1 #x005B #x005C #x005D #x005E #x005F #x0060 #x11BC #x116E #x1166 #x1175 #x11AF #x1161 #x1173 #x1112 #x1103 #x110B #x1100 #x110C #x1105 #x1109 #x1107 #x116E #x11BA #x1165 #x11AB #x1167 #x1102 #x1169 #x11B8 #x11A8 #x1106 #x11B7 #x007B #x007C #x007D #x007E))
(defconst hangul-input-K3-Semoe-2017-layout
  (hangul-input--make-keymap #x21 hangul-input-K3-Semoe-2017-layout-codes))

(defconst hangul-input-K3-Oesol-Typewriter-combination-table
  '(
    ((#x1100 #x1100) . #x1101)
    ((#x1103 #x1103) . #x1104)
    ((#x1107 #x1107) . #x1108)
    ((#x1109 #x1109) . #x110A)
    ((#x110C #x110C) . #x110D)
    ((#x1169 #x1161) . #x116A)
    ((#x1169 #x1162) . #x116B)
    ((#x1169 #x1175) . #x116C)
    ((#x116E #x1165) . #x116F)
    ((#x116E #x1166) . #x1170)
    ((#x116E #x1175) . #x1171)
    ((#x1173 #x1175) . #x1174)
  ))
(defconst hangul-input-K3-2015-additional-fortis-combination-table
  '(
    ((#x1100 #x110B) . #x1101)
    ((#x110B #x1100) . #x1101)
    ((#x1103 #x1106) . #x1104)
    ((#x1106 #x1103) . #x1104)
    ((#x1107 #x110C) . #x1108)
    ((#x110C #x1107) . #x1108)
    ((#x1109 #x1112) . #x110A)
    ((#x1112 #x1109) . #x110A)
    ((#x110C #x1100) . #x110D)
    ((#x1100 #x110C) . #x110D)
  ))
(defconst hangul-input-K3-reverse-compound-sound-combination-table
  '(
    ((#x11A8 #x11B7) . #x11A9)
    ((#x11B7 #x11A8) . #x11A9)
    ((#x11BA #x11A8) . #x11AA)
    ((#x11BD #x11AB) . #x11AC)
    ((#x11C2 #x11AB) . #x11AD)
    ((#x11A8 #x11AF) . #x11B0)
    ((#x11B7 #x11AF) . #x11B1)
    ((#x11B8 #x11AF) . #x11B2)
    ((#x11BA #x11AF) . #x11B3)
    ((#x11C0 #x11AF) . #x11B4)
    ((#x11C1 #x11AF) . #x11B5)
    ((#x11C2 #x11AF) . #x11B6)
    ((#x11BA #x11B8) . #x11B9)
  ))
(defconst hangul-input-K3-D1-additional-combination-table
  '(
    ((#x1100 #x110B) . #x1101)
    ((#x110B #x1100) . #x1101)
    ((#x1100 #x1103) . #x1104)
    ((#x1103 #x1100) . #x1104)
    ((#x1107 #x110B) . #x1108)
    ((#x110B #x1107) . #x1108)
    ((#x1100 #x1109) . #x110A)
    ((#x1109 #x1100) . #x110A)
    ((#x110C #x110B) . #x110D)
    ((#x110B #x110C) . #x110D)
  ))
(defconst hangul-input-K3-Sin3-Gongdong-additional-combination-table
  '(
    ((#x1100 #x110B) . #x1101)
    ((#x1106 #x1103) . #x1104)
    ((#x1107 #x110C) . #x1108)
    ((#x1107 #x110B) . #x1108)
    ((#x1112 #x1109) . #x110A)
    ((#x1109 #x110C) . #x110A)
    ((#x110C #x1100) . #x110D)
  ))
(defconst hangul-input-K3-Sin3-Cham-additional-combination-table
  '(
    ((#x1175 #x1161) . #x1163)
    ((#x11A8 #x11B7) . #x11A9)
    ((#x11A8 #x11BB) . #x11AA)
    ((#x11BA #x11A8) . #x11AA)
    ((#x11A8 #x11AB) . #x11AC)
    ((#x11BD #x11AB) . #x11AC)
    ((#x11AB #x11BC) . #x11AD)
    ((#x11BC #x11AB) . #x11AD)
    ((#x11C2 #x11AB) . #x11AD)
    ((#x11A8 #x11AF) . #x11B0)
    ((#x11B7 #x11AF) . #x11B1)
    ((#x11AB #x11B7) . #x11B2)
    ((#x11B7 #x11AB) . #x11B2)
    ((#x11B8 #x11AF) . #x11B2)
    ((#x11AF #x11BB) . #x11B3)
    ((#x11BB #x11AF) . #x11B3)
    ((#x11C0 #x11AF) . #x11B4)
    ((#x11C1 #x11AF) . #x11B5)
    ((#x11BC #x11AF) . #x11B6)
    ((#x11AF #x11BC) . #x11B6)
    ((#x11C2 #x11AF) . #x11B6)
    ((#x11BC #x11B7) . #x11B6)
    ((#x11BA #x11B8) . #x11B9)
    ((#x11A8 #x11B8) . #x11BF)
    ((#x1109 #x1100) . #x11AA)
    ((#x110C #x1102) . #x11AC)
    ((#x1102 #x1112) . #x11AD)
    ((#x1105 #x1100) . #x11AF)
    ((#x1105 #x1106) . #x11B1)
    ((#x1105 #x1109) . #x11B4)
    ((#x1105 #x1110) . #x11B4)
    ((#x1105 #x1111) . #x11C1)
    ((#x1105 #x1112) . #x11B6)
    ((#x1107 #x1109) . #x11B9)
  ))
(defconst hangul-input-K3-LGG-OH-combination-table
  '(
    ((#x1100 #x1100) . #x1101)
    ((#x1103 #x1100) . #x1104)
    ((#x1107 #x1100) . #x1108)
    ((#x1109 #x1100) . #x110A)
    ((#x110C #x1100) . #x110D)
    ((#x1100 #x110B) . #x110F)
    ((#x1103 #x110B) . #x1110)
    ((#x1107 #x110B) . #x1111)
    ((#x110C #x110B) . #x110E)
    ((#x110B #x110B) . #x1112)
    ((#x1169 #x1161) . #x116A)
    ((#x1169 #x1162) . #x116B)
    ((#x1169 #x1175) . #x116C)
    ((#x116E #x1165) . #x116F)
    ((#x116E #x1166) . #x1170)
    ((#x116E #x1175) . #x1171)
    ((#x1163 #x1163) . #x1164)
    ((#x11AB #x11AB) . #x11C0)
    ((#x11AF #x11AF) . #x11BF)
    ((#x11B7 #x11B7) . #x11AE)
    ((#x11B8 #x11B8) . #x11C1)
    ((#x11BA #x11BA) . #x11BD)
    ((#x11BB #x11BB) . #x11BE)
    ((#x11BC #x11BC) . #x11C2)
    ((#x11A8 #x11A8) . #x11A9)
    ((#x11A8 #x11BA) . #x11AA)
    ((#x11AB #x11BA) . #x11AC)
    ((#x11AB #x11BC) . #x11AD)
    ((#x11AF #x11A8) . #x11B0)
    ((#x11AF #x11B7) . #x11B1)
    ((#x11AF #x11B8) . #x11B2)
    ((#x11AF #x11BA) . #x11B3)
    ((#x11AF #x11AB) . #x11B4)
    ((#x11B2 #x11B8) . #x11B5)
    ((#x11AF #x11BC) . #x11B6)
    ((#x11B8 #x11BA) . #x11B9)
  ))
(defconst hangul-input-K3-Semoe-2014-combination-table
  '(
    ((#x1161 #x1169 #x1175) . #x116B)
    ((#x1100 #x110B) . #x1101)
    ((#x1103 #x110B) . #x1104)
    ((#x1106 #x110B) . #x1104)
    ((#x1107 #x110B) . #x1108)
    ((#x1109 #x110B) . #x110A)
    ((#x110B #x110C) . #x110D)
    ((#x1100 #x1112) . #x110F)
    ((#x1103 #x1112) . #x1110)
    ((#x1107 #x1112) . #x1111)
    ((#x1109 #x1112) . #x110E)
    ((#x110C #x1112) . #x110E)
    ((#x1161 #x1175) . #x1162)
    ((#x1161 #x1165) . #x116D)
    ((#x1161 #x1166) . #x1163)
    ((#x1161 #x116E) . #x1172)
    ((#x1161 #x1165) . #x116D)
    ((#x1165 #x1167) . #x1164)
    ((#x1166 #x1175) . #x1168)
    ((#x1169 #x1175) . #x116C)
    ((#x1161 #x1169) . #x116A)
    ((#x1166 #x1169) . #x1168)
    ((#x1169 #x1169) . #x116D)
    ((#x1169 #x116E) . #x116D)
    ((#x116A #x1175) . #x116B)
    ((#x1167 #x1169) . #x1164)
    ((#x116F #x1175) . #x1170)
    ((#x1165 #x116E) . #x116F)
    ((#x1166 #x116E) . #x1170)
    ((#x116E #x1175) . #x1171)
    ((#x1173 #x1175) . #x1174)
    ((#x1175 #x119E) . #x11A1)
    ((#x11A8 #x11BA) . #x11AA)
    ((#x11AB #x11AB) . #x11AD)
    ((#x11AB #x11AF) . #x11AC)
    ((#x11AB #x11BB) . #x11AD)
    ((#x11AB #x11B7) . #x11C0)
    ((#x11AB #x11C2) . #x11AD)
    ((#x11AE #x11AF) . #x11B4)
    ((#x11AE #x11B8) . #x11B5)
    ((#x11AE #x11BB) . #x11C0)
    ((#x11AE #x11C2) . #x11C0)
    ((#x11A8 #x11AF) . #x11B0)
    ((#x11AF #x11B7) . #x11B1)
    ((#x11AF #x11B8) . #x11B5)
    ((#x11AF #x11BA) . #x11B9)
    ((#x11AF #x11BC) . #x11B2)
    ((#x11A8 #x11B7) . #x11B0)
    ((#x11B7 #x11BB) . #x11AE)
    ((#x11B7 #x11C2) . #x11B4)
    ((#x11B8 #x11BA) . #x11B9)
    ((#x11B8 #x11C2) . #x11C1)
    ((#x11B9 #x11BB) . #x11B3)
    ((#x11BA #x11BB) . #x11BE)
    ((#x11BA #x11BC) . #x11BB)
    ((#x11BA #x11C2) . #x11B3)
    ((#x11A8 #x11BB) . #x11BF)
    ((#x11AB #x11BB) . #x11C2)
    ((#x11AF #x11BB) . #x11BD)
    ((#x11B7 #x11BB) . #x11AE)
    ((#x11B8 #x11BB) . #x11C1)
    ((#x11BA #x11BB) . #x11BE)
    ((#x11BB #x11BC) . #x11B8)
    ((#x11BB #x11C2) . #x11B6)
    ((#x11A8 #x11BC) . #x11A9)
    ((#x11AB #x11BC) . #x11C1)
    ((#x11B7 #x11BC) . #x11B4)
    ((#x11B8 #x11BC) . #x11B5)
    ((#x11BA #x11BC) . #x11BB)
    ((#x11BB #x11BC) . #x11B6)
    ((#x11BC #x11C2) . #x11B5)
    ((#x11A8 #x11C2) . #x11BF)
    ((#x11AE #x11C2) . #x11C0)
    ((#x11B8 #x11C2) . #x11C1)
  ))
(defconst hangul-input-K3-Semoe-2015-combination-table
  '(
    ((#x1161 #x1169 #x1175) . #x116A)
    ((#x1165 #x116E #x1175) . #x1170)
    ((#x1100 #x110B) . #x1101)
    ((#x1103 #x110B) . #x1104)
    ((#x1107 #x110B) . #x1108)
    ((#x1109 #x110B) . #x110A)
    ((#x110B #x110C) . #x110D)
    ((#x1100 #x1112) . #x110F)
    ((#x1103 #x1112) . #x1110)
    ((#x1107 #x1112) . #x1111)
    ((#x110C #x1112) . #x110E)
    ((#x1161 #x1175) . #x1162)
    ((#x1161 #x1165) . #x116D)
    ((#x1161 #x1165) . #x116D)
    ((#x1165 #x1167) . #x1164)
    ((#x1169 #x1175) . #x116C)
    ((#x1161 #x1169) . #x116A)
    ((#x1166 #x1169) . #x1168)
    ((#x1165 #x1169) . #x1163)
    ((#x1169 #x1169) . #x116D)
    ((#x1169 #x116E) . #x1172)
    ((#x116A #x1175) . #x116B)
    ((#x1167 #x1169) . #x1164)
    ((#x116F #x1175) . #x1170)
    ((#x1165 #x116E) . #x116F)
    ((#x1166 #x116E) . #x1170)
    ((#x116E #x1175) . #x1171)
    ((#x1173 #x1175) . #x1174)
    ((#x119E #x119E) . #x11A2)
    ((#x11A8 #x11BA) . #x11AA)
    ((#x11AB #x11AB) . #x11AD)
    ((#x11AB #x11AF) . #x11AC)
    ((#x11AB #x11B7) . #x11C0)
    ((#x11AB #x11C2) . #x11AD)
    ((#x11A8 #x11AF) . #x11B0)
    ((#x11AF #x11B7) . #x11B1)
    ((#x11AF #x11B8) . #x11B2)
    ((#x11AF #x11BA) . #x11B3)
    ((#x11A8 #x11B7) . #x11B0)
    ((#x11B8 #x11BA) . #x11B9)
    ((#x11A8 #x11BB) . #x11BF)
    ((#x11AB #x11BB) . #x11C2)
    ((#x11AF #x11BB) . #x11BD)
    ((#x11B7 #x11BB) . #x11AE)
    ((#x11B8 #x11BB) . #x11C1)
    ((#x11BA #x11BB) . #x11BE)
    ((#x11BB #x11BC) . #x11B6)
    ((#x11A8 #x11BC) . #x11A9)
    ((#x11AB #x11BC) . #x11AD)
    ((#x11B7 #x11BC) . #x11B4)
    ((#x11B8 #x11BC) . #x11B5)
    ((#x11BA #x11BC) . #x11BB)
    ((#x11BB #x11BC) . #x11B6)
    ((#x11A8 #x11C2) . #x11BF)
    ((#x11AE #x11C2) . #x11C0)
    ((#x11B8 #x11C2) . #x11C1)
  ))
(defconst hangul-input-K3-Semoe-2016-combination-table
  '(
    ((#x1161 #x1169 #x1175) . #x116B)
    ((#x11A8 #x11B7 #x11BB) . #x11AA)
    ((#x11AF #x11B8 #x11BB) . #x11C0)
    ((#x11AF #x11BA #x11BB) . #x11A9)
    ((#x11B8 #x11BA #x11BB) . #x11B1)
    ((#x1100 #x110B) . #x1101)
    ((#x1103 #x110B) . #x1104)
    ((#x1107 #x110B) . #x1108)
    ((#x1109 #x110B) . #x110A)
    ((#x110B #x110C) . #x110D)
    ((#x1100 #x1112) . #x110F)
    ((#x1103 #x1112) . #x1110)
    ((#x1107 #x1112) . #x1111)
    ((#x110C #x1112) . #x110E)
    ((#x1161 #x1175) . #x1162)
    ((#x1161 #x1165) . #x116D)
    ((#x1161 #x1165) . #x116D)
    ((#x1169 #x1175) . #x116C)
    ((#x1161 #x1169) . #x116A)
    ((#x1166 #x1169) . #x1168)
    ((#x1165 #x1169) . #x1163)
    ((#x1169 #x1169) . #x116D)
    ((#x1169 #x116E) . #x1172)
    ((#x116A #x1175) . #x116B)
    ((#x1167 #x1169) . #x1164)
    ((#x116F #x1175) . #x1170)
    ((#x1165 #x116E) . #x116F)
    ((#x1166 #x116E) . #x1170)
    ((#x116E #x1175) . #x1171)
    ((#x1173 #x1175) . #x1174)
    ((#x11A8 #x11BA) . #x11AA)
    ((#x11AB #x11AB) . #x11AD)
    ((#x11AB #x11AF) . #x11AC)
    ((#x11AB #x11B7) . #x11C0)
    ((#x11AB #x11C2) . #x11AD)
    ((#x11A8 #x11AF) . #x11B0)
    ((#x11AF #x11B7) . #x11B1)
    ((#x11AF #x11B8) . #x11B2)
    ((#x11AF #x11BA) . #x11B3)
    ((#x11AF #x11BC) . #x11A8)
    ((#x11A8 #x11B7) . #x11B0)
    ((#x11B8 #x11BA) . #x11B9)
    ((#x11A8 #x11BB) . #x11BF)
    ((#x11AB #x11BB) . #x11C2)
    ((#x11AF #x11BB) . #x11BD)
    ((#x11B7 #x11BB) . #x11AE)
    ((#x11B8 #x11BB) . #x11C1)
    ((#x11BA #x11BB) . #x11BE)
    ((#x11BB #x11BC) . #x11B6)
    ((#x11A8 #x11BC) . #x11A9)
    ((#x11AB #x11BC) . #x11AD)
    ((#x11B7 #x11BC) . #x11B4)
    ((#x11B8 #x11BC) . #x11B5)
    ((#x11BA #x11BC) . #x11BB)
    ((#x11BB #x11BC) . #x11B6)
    ((#x11A8 #x11C2) . #x11BF)
    ((#x11AE #x11C2) . #x11C0)
    ((#x11B8 #x11C2) . #x11C1)
  ))
(defconst hangul-input-K3-Semoe-2017-combination-table
  '(
    ((#x1161 #x1169 #x1175) . #x116B)
    ((#x11A8 #x11B7 #x11BB) . #x11AA)
    ((#x11AF #x11B8 #x11BB) . #x11C0)
    ((#x11AF #x11BA #x11BB) . #x11A9)
    ((#x11B8 #x11BA #x11BB) . #x11B1)
    ((#x1100 #x110B) . #x1101)
    ((#x1103 #x110B) . #x1104)
    ((#x1107 #x110B) . #x1108)
    ((#x1109 #x110B) . #x110A)
    ((#x110B #x110C) . #x110D)
    ((#x1100 #x1112) . #x110F)
    ((#x1103 #x1112) . #x1110)
    ((#x1107 #x1112) . #x1111)
    ((#x110C #x1112) . #x110E)
    ((#x1161 #x1175) . #x1162)
    ((#x1161 #x1165) . #x116D)
    ((#x1161 #x1165) . #x116D)
    ((#x1169 #x1175) . #x116C)
    ((#x1161 #x1169) . #x116A)
    ((#x1166 #x1169) . #x1168)
    ((#x1165 #x1169) . #x1163)
    ((#x1169 #x1169) . #x116D)
    ((#x1169 #x116E) . #x1172)
    ((#x116A #x1175) . #x116B)
    ((#x1167 #x1169) . #x1164)
    ((#x116F #x1175) . #x1170)
    ((#x1165 #x116E) . #x116F)
    ((#x1166 #x116E) . #x1170)
    ((#x116E #x1175) . #x1171)
    ((#x1173 #x1175) . #x1174)
    ((#x11A8 #x11BA) . #x11AA)
    ((#x11AB #x11AB) . #x11AD)
    ((#x11AB #x11AF) . #x11AC)
    ((#x11AB #x11B7) . #x11C0)
    ((#x11AB #x11C2) . #x11AD)
    ((#x11A8 #x11AF) . #x11B0)
    ((#x11AF #x11B7) . #x11B1)
    ((#x11AF #x11B8) . #x11B2)
    ((#x11AF #x11BA) . #x11B3)
    ((#x11AF #x11BC) . #x11A8)
    ((#x11A8 #x11B7) . #x11B0)
    ((#x11B8 #x11BA) . #x11B9)
    ((#x11A8 #x11BB) . #x11BF)
    ((#x11AB #x11BB) . #x11C2)
    ((#x11AF #x11BB) . #x11BD)
    ((#x11B7 #x11BB) . #x11AE)
    ((#x11B8 #x11BB) . #x11C1)
    ((#x11BA #x11BB) . #x11BE)
    ((#x11BB #x11BC) . #x11B6)
    ((#x11A8 #x11BC) . #x11A9)
    ((#x11AB #x11BC) . #x11AD)
    ((#x11B7 #x11BC) . #x11B4)
    ((#x11B8 #x11BC) . #x11B5)
    ((#x11BA #x11BC) . #x11BB)
    ((#x11BB #x11BC) . #x11B6)
    ((#x11A8 #x11C2) . #x11BF)
    ((#x11AE #x11C2) . #x11C0)
    ((#x11B8 #x11C2) . #x11C1)
  ))
(defconst hangul-input-En-QWERTY-layout-codes
  '(#x21 #x22 #x23 #x24 #x25 #x26 #x27 #x28 #x29 #x2A #x2B #x2C #x2D #x2E #x2F #x30 #x31 #x32 #x33 #x34 #x35 #x36 #x37 #x38 #x39 #x3A #x3B #x3C #x3D #x3E #x3F #x40 #x41 #x42 #x43 #x44 #x45 #x46 #x47 #x48 #x49 #x4A #x4B #x4C #x4D #x4E #x4F #x50 #x51 #x52 #x53 #x54 #x55 #x56 #x57 #x58 #x59 #x5A #x5B #x5C #x5D #x5E #x5F #x60 #x61 #x62 #x63 #x64 #x65 #x66 #x67 #x68 #x69 #x6A #x6B #x6C #x6D #x6E #x6F #x70 #x71 #x72 #x73 #x74 #x75 #x76 #x77 #x78 #x79 #x7A #x7B #x7C #x7D #x7E))
(defconst hangul-input-En-QWERTY-layout
  (hangul-input--make-keymap #x21 hangul-input-En-QWERTY-layout-codes))

(defconst hangul-input-hangeul-combination-table-default
  '(

  ))
(defconst hangul-input-layouts
  '(
    ("QWERTY" . (:keymap hangul-input-En-QWERTY-layout :type 3set :combination-table hangul-input-hangeul-combination-table-default :description "QWERTY"))
    ("Dvorak" . (:keymap hangul-input-En-Dvorak-layout :type 3set :combination-table hangul-input-hangeul-combination-table-default :description "Dvorak"))
    ("Colemak" . (:keymap hangul-input-En-Colemak-layout :type 3set :combination-table hangul-input-hangeul-combination-table-default :description "Colemak"))
    ("Workman" . (:keymap hangul-input-En-Workman-layout :type 3set :combination-table hangul-input-hangeul-combination-table-default :description "Workman"))
    ("2-KSX5002" . (:keymap hangul-input-K2-KSX5002-layout :type 2set :combination-table hangul-input-K2-hangeul-combination-table :description "한국 표준 (KS X 5002)"))
    ("2-KSX5002-y" . (:keymap hangul-input-K2-KSX5002-y-layout :type 2set :combination-table hangul-input-hangeul-combination-table-default :description "두벌식 옛한글 (KS X 5002 응용)"))
    ("2-KPS9256" . (:keymap hangul-input-K2-KPS9256-layout :type 2set :combination-table hangul-input-K2-hangeul-combination-table :description "조선 국규 (KPS 9256)"))
    ("3-90" . (:keymap hangul-input-K3-90-layout :type 3set :combination-table hangul-input-hangeul-combination-table-default :description "3-90 (한글 문화원, IBM 세벌식)"))
    ("3-93-y" . (:keymap hangul-input-K3-93y-layout :type 3set :combination-table hangul-input-hangeul-combination-table-default :description "3-93 옛한글 (3-90 응용)"))
    ("3-sun2014" . (:keymap hangul-input-K3-sun2014-layout :type 3set :combination-table hangul-input-K3-sun2014-combination-table :description "안종혁 순아래 2014 (3-90 응용)"))
    ("3-91" . (:keymap hangul-input-K3-91-layout :type 3set :combination-table hangul-input-hangeul-combination-table-default :description "3-91 (공병우 최종 자판) (한글 문화원, 매킨토시 세벌식)"))
    ("3-91_noshift" . (:keymap hangul-input-K3-3-91-noshift-layout :type 3set :combination-table hangul-input-K3-3-91-noshift-combination-table :description "3-91 조합 순아래"))
    ("Sin3-P2" . (:keymap hangul-input-K3-Sin3-P2-layout :type 3set :combination-table hangul-input-K3-Sin3-P2-combination-table :description "신세벌식 P2"))
    ("3m-Semoe" . (:keymap hangul-input-K3-Semoe-2018-layout :type moachigi :combination-table hangul-input-K3-Semoe-2018-combination-table :description "세모이 2018 (세벌식 모아치기 e-2018)"))
    ("2-GJS" . (:keymap hangul-input-K2-GimJunseong-typewriter-layout :type 2set :combination-table hangul-input-hangeul-combination-table-default :description "김준성 풀어쓰기 수동 타자기 (1940년대)"))
    ("2-HGS_1952" . (:keymap hangul-input-K2-HGS-1952-teletypewriter-layout :type 2set :combination-table hangul-input-hangeul-combination-table-default :description "한당욱·김철수·신한종 풀어쓰기 전신 타자기 (1952)"))
    ("2-Jang_1953" . (:keymap hangul-input-K2-Jang-1953-teletypewriter-layout :type 2set :combination-table hangul-input-hangeul-combination-table-default :description "장봉선 풀어쓰기 전신 타자기 (1953) (체신부 통신용)"))
    ("2-Bag_Song_1968" . (:keymap hangul-input-K2-Bag-Song-1968-layout :type 2set :combination-table hangul-input-hangeul-combination-table-default :description "박영효·송계범 전신 타자기 자판 설계안 (1968)"))
    ("2-Gaon26KM" . (:keymap hangul-input-K2-Gaon-KSX5002-layout :type 2set :combination-table hangul-input-hangeul-combination-table-default :description "가온한글26KM"))
    ("4t-1969" . (:keymap hangul-input-K4-1969-Typewriter-layout :type 3set :combination-table hangul-input-K4-1969-Typewriter-combination-table :description "1969 네벌식 타자기 표준 (과학기술처)"))
    ("3t-Oesol" . (:keymap hangul-input-K3-Oesol-Typewriter-layout :type 3set :combination-table hangul-input-K3-Oesol-Typewriter-combination-table :description "외솔 타자기 (1981, 최동식·김광성)"))
    ("4t-1985" . (:keymap hangul-input-K4-1985-Typewriter-layout :type 3set :combination-table hangul-input-hangeul-combination-table-default :description "1985 두벌식 배열 호환형 타자기 (과학기술처)"))
    ("3t-Gong_Munjang" . (:keymap hangul-input-K3-Gong-Munjang-layout :type 3set :combination-table hangul-input-hangeul-combination-table-default :description "공병우 문장용 타자기"))
    ("3-87" . (:keymap hangul-input-K3-87-layout :type 3set :combination-table hangul-input-hangeul-combination-table-default :description "3-87"))
    ("3-89" . (:keymap hangul-input-K3-89-layout :type 3set :combination-table hangul-input-hangeul-combination-table-default :description "3-89"))
    ("3-891" . (:keymap hangul-input-K3-891-layout :type 3set :combination-table hangul-input-hangeul-combination-table-default :description "3-891"))
    ("3-95" . (:keymap hangul-input-K3-95-proposal-layout :type 3set :combination-table hangul-input-hangeul-combination-table-default :description "3-95 자판안 (김창용)"))
    ("3-sun1990" . (:keymap hangul-input-K3-sun1990-layout :type 3set :combination-table hangul-input-hangeul-combination-table-default :description "안종혁 순아래 1990 (한 손 자판, no-shift)  (3-90 응용)"))
    ("3-Gaon38A" . (:keymap hangul-input-K3-Gaon38A-layout :type 3set :combination-table hangul-input-Gaon38A-combination-table :description "김국 38A (가온세벌38A)"))
    ("3-2011" . (:keymap hangul-input-K3-2011-layout :type 3set :combination-table hangul-input-hangeul-combination-table-default :description "3-2011 (문장 입력용)"))
    ("3-2011-y" . (:keymap hangul-input-K3-2011-layout :type 3set :combination-table hangul-input-hangeul-combination-table-default :description "3-2011 옛한글"))
    ("3-2012" . (:keymap hangul-input-K3-2012-layout :type 3set :combination-table hangul-input-hangeul-combination-table-default :description "3-2012"))
    ("3-2012-y" . (:keymap hangul-input-K3-2012-layout :type 2set :combination-table hangul-input-hangeul-combination-table-default :description "3-2012 옛한글"))
    ("314" . (:keymap hangul-input-K3-14-proposal-layout :type 3set :combination-table hangul-input-hangeul-combination-table-default :description "한글문화원 314 자판안"))
    ("314_gm" . (:keymap hangul-input-K3-14-proposal-layout :type 3set :combination-table hangul-input-hangeul-combination-table-default :description "한글문화원 314 자판안 (+ 갈마들이)"))
    ("3-2014" . (:keymap hangul-input-K3-2014-layout :type 3set :combination-table hangul-input-K3-Galmadeuli-Gong3-combination-table :description "3-2014"))
    ("3-2014-y" . (:keymap hangul-input-K3-2014-layout :type 3set :combination-table hangul-input-hangeul-combination-table-default :description "3-2014 옛한글"))
    ("3-2015" . (:keymap hangul-input-K3-2015-layout :type 3set :combination-table hangul-input-K3-2015-combination-table :description "3-2015"))
    ("3-2015-y" . (:keymap hangul-input-K3-2015y-layout :type 3set :combination-table hangul-input-K3-2015y-combination-table :description "3-2015 옛한글"))
    ("3-2015M" . (:keymap hangul-input-K3-2015M-layout :type 3set :combination-table hangul-input-K3-2015M-combination-table :description "3-2015M"))
    ("3-2015P" . (:keymap hangul-input-K3-2015P-layout :type 3set :combination-table hangul-input-K3-Galmadeuli-Gong3-combination-table :description "3-2015P"))
    ("3-2015P-y" . (:keymap hangul-input-K3-2015P-layout :type 3set :combination-table hangul-input-hangeul-combination-table-default :description "3-2015P 옛한글"))
    ("3-P3" . (:keymap hangul-input-K3-P3-layout :type 3set :combination-table hangul-input-K3-Galmadeuli-Gong3-combination-table :description "3-P3"))
    ("3-P2" . (:keymap hangul-input-K3-P2-layout :type 3set :combination-table hangul-input-K3-Galmadeuli-Gong3-combination-table :description "3-P2"))
    ("3-D1" . (:keymap hangul-input-K3-D1-layout :type 3set :combination-table hangul-input-K3-D1-combination-table :description "3-D1"))
    ("3-D1-y" . (:keymap hangul-input-K3-D1-y-layout :type 3set :combination-table hangul-input-K3-D1-y-combination-table :description "3-D1 옛한글"))
    ("3-D2" . (:keymap hangul-input-K3-D2-layout :type 3set :combination-table hangul-input-K3-Galmadeuli-Gong3-combination-table :description "3-D2"))
    ("3-D2-y" . (:keymap hangul-input-K3-D2-y-layout :type 2set :combination-table hangul-input-hangeul-combination-table-default :description "3-D2 옛한글"))
    ("3-18Na" . (:keymap hangul-input-K3-18Na-layout :type 3set :combination-table hangul-input-K3-18Na-combination-table :description "3-18Na"))
    ("Sin3-1995" . (:keymap hangul-input-K3-Sin3-1995-layout :type 3set :combination-table hangul-input-hangeul-combination-table-default :description "신세벌식 1995 (신광조 원안)"))
    ("Sin3-BGN" . (:keymap hangul-input-K3-Sin3-BGN-layout :type 3set :combination-table hangul-input-hangeul-combination-table-default :description "박경남 신세벌식"))
    ("Sin3-2003" . (:keymap hangul-input-K3-Sin3-2003-layout :type 3set :combination-table hangul-input-hangeul-combination-table-default :description "박경남 수정 신세벌식 (2003)"))
    ("Sin3-2012" . (:keymap hangul-input-K3-Sin3-2012-layout :type 3set :combination-table hangul-input-hangeul-combination-table-default :description "신세벌식 2012"))
    ("Sin3-2015" . (:keymap hangul-input-K3-Sin3-2015-layout :type 3set :combination-table hangul-input-K3-Sin3-2015-combination-table :description "신세벌식 2015"))
    ("Sin3-M" . (:keymap hangul-input-K3-Sin3-M-layout :type 3set :combination-table hangul-input-hangeul-combination-table-default :description "신세벌식 M"))
    ("Sin3-P" . (:keymap hangul-input-K3-Sin3-P-layout :type 3set :combination-table hangul-input-K3-Sin3-P-extended-combination-table :description "신세벌식 P"))
    ("Sin3-Gongdong" . (:keymap hangul-input-K3-Sin3-Gongdong-layout :type 3set :combination-table hangul-input-hangeul-combination-table-default :description "신세벌식 공동개발안 (연구)"))
    ("Sin3-Cham" . (:keymap hangul-input-K3-Sin3-Cham-layout :type 3set :combination-table hangul-input-K3-Sin3-Cham-combination-table :description "참신세벌식 v18"))
    ("3m-Anmatae" . (:keymap hangul-input-K3-Anmatae-layout :type moachigi :combination-table hangul-input-K3-Anmatae-combination-table :description "안마태 소리 글판"))
    ("3m-Semoe2014" . (:keymap hangul-input-K3-Semoe-2014-layout :type moachigi :combination-table hangul-input-K3-Semoe-2014-combination-table :description "세모이 2014 (옛 배열)"))
    ("3m-Semoe2015" . (:keymap hangul-input-K3-Semoe-2015-layout :type moachigi :combination-table hangul-input-K3-Semoe-2015-combination-table :description "세모이 2015 (옛 배열)"))
    ("3m-Semoe2016" . (:keymap hangul-input-K3-Semoe-2016-layout :type moachigi :combination-table hangul-input-K3-Semoe-2016-combination-table :description "세모이 2016 (옛 배열)"))
    ("3m-Semoe2017" . (:keymap hangul-input-K3-Semoe-2017-layout :type moachigi :combination-table hangul-input-K3-Semoe-2017-combination-table :description "세모이 2017 (옛 배열)"))
    ("3m-test" . (:keymap hangul-input-K3-Semoe-2017-layout :type moachigi :combination-table hangul-input-K3-Semoe-2017-combination-table :description "모아치기 시험"))
  ))

(provide 'hangul-input-data)
