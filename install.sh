#!/usr/bin/env bash
# Copy the mini-vulnhunt skill into ~/.claude/skills/.
# Files are copied rather than symlinked, because symlinks can break find/glob inside subagents.
set -euo pipefail

SRC_DIR="$(cd "$(dirname "$0")" && pwd)/mini-vulnhunt"
DEST_ROOT="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"
DEST_DIR="$DEST_ROOT/mini-vulnhunt"

mkdir -p "$DEST_ROOT"
rm -rf "$DEST_DIR"
cp -R "$SRC_DIR" "$DEST_DIR"

echo "Installed mini-vulnhunt to $DEST_DIR"
