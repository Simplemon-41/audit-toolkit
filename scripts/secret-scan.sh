#!/usr/bin/env bash
# Rough secret scan of the target repository. Usage: ./secret-scan.sh <path>
set -u
TARGET="${1:-.}"
echo "== Key/secret patterns =="
grep -RInE --exclude-dir=node_modules --exclude-dir=.git \
  '(private[_-]?key|mnemonic|seed phrase|api[_-]?secret|BEGIN (RSA|EC|OPENSSH) PRIVATE)' \
  "$TARGET" | head -50 || true
echo "== 64-hex strings (possible private keys, review manually) =="
grep -RInE --exclude-dir=node_modules --exclude-dir=.git \
  '0x[0-9a-fA-F]{64}' "$TARGET" | head -50 || true
echo "Done. An empty result is not a guarantee of cleanliness; review manually."
