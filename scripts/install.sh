#!/usr/bin/env bash
set -euo pipefail

TARGET_DIR="${HOME}/.local/bin"
TARGET_FILE="${TARGET_DIR}/claude-auto"
SOURCE_FILE="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/bin/claude-auto"
BASHRC_FILE="${HOME}/.bashrc"
PATH_EXPORT='export PATH="$HOME/.local/bin:$PATH"'

mkdir -p "$TARGET_DIR"
cp "$SOURCE_FILE" "$TARGET_FILE"
chmod +x "$TARGET_FILE"

if ! grep -Fq "$PATH_EXPORT" "$BASHRC_FILE"; then
  echo "$PATH_EXPORT" >> "$BASHRC_FILE"
  echo "Added ~/.local/bin to PATH in ~/.bashrc"
fi

echo "Installed claude-auto to ${TARGET_FILE}"
echo "Run: source ~/.bashrc"
echo "Then use: claude-auto or claude-auto -c"
