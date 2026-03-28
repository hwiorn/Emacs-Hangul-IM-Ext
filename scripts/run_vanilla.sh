#!/usr/bin/env bash
# Run vanilla Emacs for hangul-input testing/development.
# Usage:
#   ./scripts/run_vanilla.sh              # interactive Emacs with server
#   ./scripts/run_vanilla.sh --batch      # run ERT tests in batch mode
#
# No external dependencies required — only built-in quail is used.

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"

BOOTSTRAP='(progn
  ;; Suppress native-comp warnings in dev environment
  (setq native-comp-async-report-warnings-errors nil)
  (setq native-comp-jit-compilation nil)

  ;; Add project to load-path
  (add-to-list (quote load-path) "'"$PROJECT_DIR"'")
)'

if [ "$1" = "--batch" ]; then
  emacs -Q --batch \
    --eval "$BOOTSTRAP" \
    -l ert \
    -l hangul-input-test \
    -f ert-run-tests-batch-and-exit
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
