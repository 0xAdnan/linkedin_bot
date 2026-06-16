#!/usr/bin/env bash
# init-state.sh — create private local state files for this checkout.
#
# Safe to run repeatedly. Existing state files are preserved unless RESET=1 is
# set, which replaces them with empty/template versions.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
STATE_DIR="$SKILL_DIR/state"
EXAMPLE_DIR="$SKILL_DIR/state.example"

mkdir -p "$STATE_DIR"

copy_file() {
  local name="$1"
  if [ "${RESET:-0}" = "1" ] || [ ! -f "$STATE_DIR/$name" ]; then
    cp "$EXAMPLE_DIR/$name" "$STATE_DIR/$name"
  fi
}

copy_file activity-log.jsonl
copy_file prospects.jsonl
copy_file runner.log
copy_file insights.md
copy_file prospects-email.md
copy_file pending-posts.md
copy_file pending-actions.md

touch "$STATE_DIR/.gitkeep"

echo "LinkedIn growth state ready at $STATE_DIR"
