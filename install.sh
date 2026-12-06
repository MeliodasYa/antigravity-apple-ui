#!/usr/bin/env bash
set -euo pipefail

SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="${1:-$HOME/.gemini/config/plugins/apple-ui}"

mkdir -p "$TARGET_DIR"
if [[ "$SRC_DIR" != "$TARGET_DIR" ]]; then
  tar -C "$SRC_DIR" \
    --exclude='.git' \
    --exclude='*.zip' \
    -cf - . | tar -C "$TARGET_DIR" -xf -
fi

echo "✅ Installed apple-ui plugin to: $TARGET_DIR"
