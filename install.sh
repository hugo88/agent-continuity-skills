#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_DIR="${SKILLS_DIR:-$HOME/.config/opencode/skills}"

mkdir -p "$SKILLS_DIR"

cp -R "$ROOT_DIR/skills/session-handoff" "$SKILLS_DIR/"
cp -R "$ROOT_DIR/skills/session-resume" "$SKILLS_DIR/"

echo "Installed skills to: $SKILLS_DIR"
echo "Restart your agent or reload skills."
