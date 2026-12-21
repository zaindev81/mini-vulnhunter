#!/usr/bin/env bash
# Remove the mini-vulnhunt skill from ~/.claude/skills/.
set -euo pipefail

DEST_DIR="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}/mini-vulnhunt"

if [ -d "$DEST_DIR" ]; then
  rm -rf "$DEST_DIR"
  echo "Removed $DEST_DIR"
else
  echo "Not installed: $DEST_DIR"
fi
