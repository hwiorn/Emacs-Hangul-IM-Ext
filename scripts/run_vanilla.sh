#!/bin/bash
# Run Emacs with the current package loaded in a clean environment

# Get the absolute path of the project root
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# Run Emacs
# -Q: No init file
# -L "$PROJECT_ROOT": Add project root to load path
# -l hangul-input: Load the main file
exec emacs -Q -L "$PROJECT_ROOT" -l hangul-input --eval "(toggle-debug-on-error)"
