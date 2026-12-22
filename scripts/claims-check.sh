#!/usr/bin/env bash
# Cari klaim keamanan di docs untuk dicocokkan manual dengan kode.
set -u
TARGET="${1:-.}"
grep -RInE --include='*.md' \
  '(audited|audit|secure|aman|never|tidak pernah|only|hanya|guarantee|jamin)' \
  "$TARGET" | head -80 || true
