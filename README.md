# emacs-hangul-im-ext

A Hangul (Korean) input method for Emacs, ported from the
[Online-HanGeul-IME](https://ohi.pat.im/) JavaScript implementation.

Supports 65 keyboard layouts across three input families: 2-set (두벌식),
3-set (세벌식), and Moachigi (모아치기, chording).  Works in regular buffers,
terminal Emacs (-nw), evil-mode, isearch, and terminal emulators
(term/ansi-term/vterm/eat).

## Features

- 65 keyboard layouts: 2-set, 3-set, and Moachigi (chording)
- Compound Jong splitting (겹받침 분리): e.g. 학생, 닭고기
  - 13 compound Jong supported: ㄳ ㄵ ㄶ ㄺ ㄻ ㄼ ㄽ ㄾ ㄿ ㅀ ㅄ ㄲ ㅆ
- Evil-mode integration: composition in insert/replace states, passthrough in normal/visual
- Hangul search via evil `/` `?` and C-s isearch
- Terminal emulator support (term, ansi-term, vterm, eat) via char-mode override
- Unpacked mode: insert individual Jamo without composition (풀어쓰기, simplified)
- Uses `register-input-method` + `input-method-function` (same architecture as built-in `hangul.el`)

## Installation

Clone the repository and add to your load-path:

```elisp
(add-to-list 'load-path "/path/to/emacs-hangul-im-ext")
(require 'hangul-input)
```

With evil-mode support:

```elisp
(require 'hangul-input-ext-evil)
```

With terminal emulator support (term/vterm/eat):

```elisp
(require 'hangul-input-ext-term)
```

## Usage

**Activate the input method:**

```
C-\   (then select "korean-hangul-input")
```

Once activated, press `C-\` again to toggle on/off.

**Change layout:**

```
M-x hangul-input-set-layout
```

Type to filter by layout name or description.  The default layout is `2-KSX5002`
(Korean Standard KS X 5002).

**Toggle modes:**

| Command                                 | Description                               |
|-----------------------------------------|-------------------------------------------|
| `M-x hangul-input-toggle-unpacked-mode` | Toggle unpacked (풀어쓰기) mode           |

**Terminal emulators:**

In a term/ansi-term/vterm/eat buffer, `C-\` toggles hangul input for char-mode.
The layout follows `hangul-input-current-layout-name`.

## Configuration

```elisp
;; Chording delay in seconds (Moachigi layouts only, default 0.08)
(setq hangul-input-chording-delay 0.08)

;; Start with unpacked (Pul-eo-sseu-gi) mode enabled
(setq hangul-input-unpacked-mode t)
```

## Supported Layouts

### 2-Set (두벌식)

| Layout name      | Description                                          |
|------------------|------------------------------------------------------|
| 2-KSX5002        | 한국 표준 (KS X 5002) — Korean Standard              |
| 2-KSX5002-y      | 두벌식 옛한글 (KS X 5002 응용) — Old Hangul variant  |
| 2-KPS9256        | 조선 국규 (KPS 9256) — North Korean Standard         |
| 2-GJS            | 김준성 풀어쓰기 수동 타자기 (1940년대)               |
| 2-HGS_1952       | 한당욱·김철수·신한종 풀어쓰기 전신 타자기 (1952)     |
| 2-Jang_1953      | 장봉선 풀어쓰기 전신 타자기 (1953)                   |
| 2-Bag_Song_1968  | 박영효·송계범 전신 타자기 자판 설계안 (1968)         |
| 2-Gaon26KM       | 가온한글26KM                                         |

### 3-Set (세벌식)

#### Gong Byeong-u (공병우) series

| Layout name    | Description                                                    |
|----------------|----------------------------------------------------------------|
| 3-90           | 3-90 (한글 문화원, IBM 세벌식)                                 |
| 3-91           | 3-91 (공병우 최종 자판) (한글 문화원, 매킨토시 세벌식)         |
| 3-91_noshift   | 3-91 조합 순아래                                               |
| 3-93-y         | 3-93 옛한글 (3-90 응용)                                        |
| 3-87           | 3-87                                                           |
| 3-89           | 3-89                                                           |
| 3-891          | 3-891                                                          |
| 3-95           | 3-95 자판안 (김창용)                                           |

#### Sin3 (신세벌식) series

| Layout name   | Description                        |
|---------------|------------------------------------|
| Sin3-1995     | 신세벌식 1995 (신광조 원안)        |
| Sin3-2003     | 박경남 수정 신세벌식 (2003)        |
| Sin3-2012     | 신세벌식 2012                      |
| Sin3-2015     | 신세벌식 2015                      |
| Sin3-P        | 신세벌식 P                         |
| Sin3-P-y      | 신세벌식 P 옛한글 조합             |
| Sin3-P2       | 신세벌식 P2                        |
| Sin3-P2-y     | 신세벌식 P2 옛한글                 |
| Sin3-M        | 신세벌식 M                         |
| Sin3-BGN      | 박경남 신세벌식                    |
| Sin3-Gongdong | 신세벌식 공동개발안 (연구)         |
| Sin3-Cham     | 참신세벌식 v18                     |

#### 3-2011 through 3-2015 series

| Layout name | Description          |
|-------------|----------------------|
| 3-2011      | 3-2011 (문장 입력용) |
| 3-2011-y    | 3-2011 옛한글        |
| 3-2012      | 3-2012               |
| 3-2012-y    | 3-2012 옛한글        |
| 3-2014      | 3-2014               |
| 3-2014-y    | 3-2014 옛한글        |
| 3-2015      | 3-2015               |
| 3-2015-y    | 3-2015 옛한글        |
| 3-2015M     | 3-2015M              |
| 3-2015P     | 3-2015P              |
| 3-2015P-y   | 3-2015P 옛한글       |

#### P / D series

| Layout name | Description  |
|-------------|--------------|
| 3-P2        | 3-P2         |
| 3-P3        | 3-P3         |
| 3-D1        | 3-D1         |
| 3-D1-y      | 3-D1 옛한글  |
| 3-D2        | 3-D2         |
| 3-D2-y      | 3-D2 옛한글  |

#### Other 3-set layouts

| Layout name  | Description                                 |
|--------------|---------------------------------------------|
| 3-Gaon38A    | 김국 38A (가온세벌38A)                      |
| 3-18Na       | 3-18Na                                      |
| 314          | 한글문화원 314 자판안                       |
| 314_gm       | 한글문화원 314 자판안 (+ 갈마들이)          |
| 3-sun1990    | 안종혁 순아래 1990 (한 손 자판, no-shift)   |
| 3-sun2014    | 안종혁 순아래 2014 (3-90 응용)              |
| LGG3-OH-R    | 이건구 한 손 세벌식 오른손                  |
| LGG3-OH-L    | 이건구 한 손 세벌식 왼손                    |
| LGG3-OH-OHK  | 이건구 한 손 세벌식 한손글쇠판용            |

#### Historical / typewriter

| Layout name      | Description                                   |
|------------------|-----------------------------------------------|
| 3t-Oesol         | 외솔 타자기 (1981, 최동식·김광성)             |
| 3t-Gong_Munjang  | 공병우 문장용 타자기                          |
| 4t-1969          | 1969 네벌식 타자기 표준 (과학기술처)          |
| 4t-1985          | 1985 두벌식 배열 호환형 타자기 (과학기술처)   |

### Moachigi (모아치기, chording)

| Layout name  | Description                           |
|--------------|---------------------------------------|
| 3m-Anmatae   | 안마태 소리 글판                      |
| 3m-Semoe     | 세모이 2018 (세벌식 모아치기 e-2018)  |
| 3m-Semoe2014 | 세모이 2014 (옛 배열)                 |
| 3m-Semoe2015 | 세모이 2015 (옛 배열)                 |
| 3m-Semoe2016 | 세모이 2016 (옛 배열)                 |
| 3m-Semoe2017 | 세모이 2017 (옛 배열)                 |
| 3m-test      | 모아치기 시험                         |

## Module Structure

| File                        | Role                                                          |
|-----------------------------|---------------------------------------------------------------|
| `hangul-input.el`           | Core: input loop, quail overlay, layout selection, mode toggles |
| `hangul-input-automata.el`  | FSM: Cho/Jung/Jong transitions, compound Jong splitting, Moachigi resolution |
| `hangul-input-data.el`      | Auto-generated keymaps and combination tables (65 layouts, 25 tables) |
| `hangul-input-ext-evil.el`  | Evil-mode: restores `input-method-function` after state changes, fixes isearch |
| `hangul-input-ext-term.el`  | Terminal char-mode: intercepts printable keys in term/vterm/eat keymaps |
| `extract_layouts.py`        | Data generation: JS source -> Elisp (requires Node.js)        |
| `scripts/dump_tables.js`    | Node.js evaluator: resolves JS combination table expressions  |

## Development

Run the ERT test suite (44 cases):

```sh
# Unit and integration tests
./scripts/run_vanilla.sh

# Include evil-mode integration tests
./scripts/run_vanilla.sh --evil
```

Regenerate layout data from the upstream JS source:

```sh
python3 extract_layouts.py > hangul-input-data.el
```

This requires Node.js.  `scripts/dump_tables.js` evaluates the JS files inside
`Online-HanGeul-IME/` and resolves all `.slice()`, `.concat()`, and `.unshift()`
calls in the combination table definitions before Python converts them to Elisp.

## Known Limitations

- **Old Hangul (`-y` layouts)**: These layouts are registered and keys are mapped, but full Old Hangul composition is not supported.
- **Galmadeuli (갈마들이)**: Sin3 and some 3-set layouts include galmadeuli entries in their combination tables, but context-sensitive key remapping is not implemented, so galmadeuli input may not work as expected.
- **Abbreviation tables**: Not supported.
- **Sign extension layouts**: Not supported.
- **Typewriter layouts** (`3t-*`, `4t-*`): These use standard combining logic and may produce incorrect results for typewriter-specific key sequences.
- **Unpacked mode (풀어쓰기)**: Simplified implementation — only direct Jamo insertion is supported.  The 6 sub-options from the original Online-HanGeul-IME are not implemented.

## Acknowledgements

- [Online-HanGeul-IME](https://ohi.pat.im/) by Pat — the original JavaScript
  implementation that this package ports to Emacs Lisp.  The JS source is
  included in the `Online-HanGeul-IME/` subdirectory.
- Korean keyboard layout research community for the extensive layout data.
- Emacs built-in `hangul.el` for input method architecture reference.

## License

See individual source files for copyright notices.
