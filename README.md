# Emacs Hangul Input Extension

This package is an Emacs port of the [Online-HanGeul-IME](http://ohi.pat.im) (OHI), bringing advanced Hangul input methods to Emacs. It supports over 30 keyboard layouts, including various 2-set, 3-set, and Moachigi (chording) layouts like Ahnmatae.

## Features

*   **Extensive Layout Support**: Includes standard 2-set, 3-set (390, Final, No-Shift), and specialized layouts (Ahnmatae, Semoe, etc.) extracted directly from OHI.
*   **Moachigi (Chording)**: Supports simultaneous key presses for layouts like Ahnmatae, using a timer-based delay mechanism suitable for terminal Emacs.
*   **Sequential Automata**: Full implementation of Hangul composition logic for standard layouts.
*   **Unpacked Mode (풀어쓰기)**: Option to input Jamos individually without composition.
*   **NFD Mode (첫가끝)**: Option to input Hangul as NFD (Jamo sequences) instead of NFC (Precomposed syllables), essential for Old Hangul.
*   **Layout Descriptions**: Detailed descriptions for all layouts visible during selection.

## Installation

1.  Clone this repository.
2.  Add the directory to your `load-path`.
3.  Require the package:
    ```elisp
    (require 'hangul-input)
    ```

## Usage

1.  **Activate Input Method**:
    Type `M-x set-input-method` and select `korean-hangul-input`.

2.  **Select Layout**:
    Type `M-x hangul-input-set-layout`.
    You can choose from the list (e.g., `2-KSX5002`, `3-91`, `3m-Anmatae`).
    *Default is `3m-Anmatae`.*

3.  **Toggle Modes**:
    *   **Unpacked Mode**: `M-x hangul-input-toggle-unpacked-mode`
    *   **NFD Mode**: `M-x hangul-input-toggle-nfd-mode`

## Configuration

*   `hangul-input-chording-delay`: Delay in seconds for Moachigi input (default: 0.08).

## Development

*   **Data Generation**: `hangul-input-data.el` is auto-generated from OHI source files using `extract_layouts.py`.
    *   Requires `Online-HanGeul-IME` directory in the root.
    *   Run: `python3 extract_layouts.py > hangul-input-data.el`
*   **Testing**: Run `./scripts/run_vanilla.sh` to launch a clean Emacs instance with the package loaded.
*   **Unit Tests**: Run `emacs -Q -batch -L . -l hangul-input-test.el -f ert-run-tests-batch-and-exit`.

## Credits

*   Based on logic and data from [Online-HanGeul-IME](http://ohi.pat.im).
*   Reference logic from [libhangul](https://github.com/libhangul/libhangul).
