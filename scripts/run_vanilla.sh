#!/usr/bin/env bash
# Run vanilla Emacs for hangul-input testing/development.
# Usage:
#   ./scripts/run_vanilla.sh              # interactive Emacs (no evil)
#   ./scripts/run_vanilla.sh --evil       # interactive Emacs with evil-mode
#   ./scripts/run_vanilla.sh --batch      # run ERT tests in batch mode

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"

BOOTSTRAP='(progn
  ;; Suppress native-comp warnings in dev environment
  (setq native-comp-async-report-warnings-errors nil)
  (setq native-comp-jit-compilation nil)

  ;; Package archives (for evil install)
  (require (quote package))
  (setq package-user-dir (expand-file-name ".dev-packages" "'"$PROJECT_DIR"'"))
  (add-to-list (quote package-archives) (quote ("melpa" . "https://melpa.org/packages/")) t)
  (package-initialize)

  ;; Add project to load-path
  (add-to-list (quote load-path) "'"$PROJECT_DIR"'")
)'

if [ "$1" = "--batch" ]; then
  emacs -Q --batch \
    --eval "$BOOTSTRAP" \
    -l ert \
    -l hangul-input-test \
    -f ert-run-tests-batch-and-exit
elif [ "$1" = "--evil" ]; then
  emacs -Q \
    --eval "$BOOTSTRAP" \
    --eval "(progn
              (require 'server)
              (unless (server-running-p)
                (server-start))

              ;; Install evil if needed
              (unless (package-installed-p 'evil)
                (package-refresh-contents)
                (package-install 'evil))
              (require 'evil)
              (evil-mode 1)

              ;; Load hangul-input + extensions
              (load-file (expand-file-name \"hangul-input.el\" \"$PROJECT_DIR\"))
              (load-file (expand-file-name \"hangul-input-ext-evil.el\" \"$PROJECT_DIR\"))
              (load-file (expand-file-name \"hangul-input-ext-term.el\" \"$PROJECT_DIR\"))
              (setq default-input-method \"korean-hangul-input\")
              (message \"hangul-input + evil loaded. C-\\\\ to activate hangul. / to search.\"))"
else
  emacs -Q \
    --eval "$BOOTSTRAP" \
    --eval "(progn
              (require 'server)
              (unless (server-running-p)
                (server-start))
              (require 'hangul-input)
              (message \"hangul-input loaded. Use C-\\\\ to activate korean-hangul-input.\"))"
fi
