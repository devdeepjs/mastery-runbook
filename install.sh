#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_NAME="mastery-runbook"

copy_skill() {
  local dest="$1"
  mkdir -p "$dest/references" "$dest/scripts" "$dest/templates"
  cp "$REPO_DIR/SKILL.md" "$dest/SKILL.md"
  cp "$REPO_DIR/references/authoring-guide.md" "$dest/references/authoring-guide.md"
  cp "$REPO_DIR/scripts/runbook_server.py" "$dest/scripts/runbook_server.py"
  cp "$REPO_DIR/templates/manifest.json" "$dest/templates/manifest.json"
  cp "$REPO_DIR/templates/questions.json" "$dest/templates/questions.json"
  chmod +x "$dest/scripts/runbook_server.py"
  echo "Installed $SKILL_NAME -> $dest"
}

INSTALLED=0

if [ "${1:-}" = "--target" ] && [ -n "${2:-}" ]; then
  copy_skill "$2"
  exit 0
fi

if [ -d "$HOME/.pi/agent" ]; then
  copy_skill "$HOME/.pi/agent/skills/$SKILL_NAME"
  INSTALLED=$((INSTALLED + 1))
fi
if [ -d "$HOME/.hermes" ]; then
  copy_skill "$HOME/.hermes/skills/productivity/$SKILL_NAME"
  INSTALLED=$((INSTALLED + 1))
fi
if [ -d "$HOME/.claude" ]; then
  copy_skill "$HOME/.claude/skills/$SKILL_NAME"
  INSTALLED=$((INSTALLED + 1))
fi
if [ -d "$HOME/.cursor" ]; then
  copy_skill "$HOME/.cursor/skills/$SKILL_NAME"
  INSTALLED=$((INSTALLED + 1))
fi
if [ -d "$HOME/.codex" ]; then
  copy_skill "$HOME/.codex/skills/$SKILL_NAME"
  INSTALLED=$((INSTALLED + 1))
fi

if [ "$INSTALLED" -eq 0 ]; then
  echo "No standard agent home (~/.pi/agent, ~/.hermes, ~/.claude, ~/.cursor, ~/.codex) detected."
  echo "Run: ./install.sh --target /path/to/your/skills/$SKILL_NAME"
  exit 1
fi

echo "Done ($INSTALLED target(s)). Restart your agent or reload skills to use mastery-runbook."
