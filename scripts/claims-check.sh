#!/usr/bin/env bash
# Find security claims in the docs for manual cross-checking against the code.
set -u
TARGET="${1:-.}"
grep -RInE --include='*.md' \
  '(audited|audit|secure|never|only|guarantee)' \
  "$TARGET" | head -80 || true
