#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
AGY_CONFIG="$HOME/.gemini/config"
AGENTS_SKILLS="$HOME/.agents/skills"

mkdir -p "$AGY_CONFIG" "$HOME/.agents"

backup_and_link() {
  local src="$1"
  local dst="$2"
  if [ -e "$dst" ] && [ ! -L "$dst" ]; then
    mv "$dst" "${dst}.bak.$(date +%Y%m%d%H%M%S)"
  fi
  ln -sfn "$src" "$dst"
}

# 1. Shared skills (~/.agents/skills y .skill-lock.json)
backup_and_link "$REPO_DIR/agents-skills" "$AGENTS_SKILLS"
backup_and_link "$REPO_DIR/.skill-lock.json" "$HOME/.agents/.skill-lock.json"

# 2. Antigravity global config (~/.gemini/config)
backup_and_link "$REPO_DIR/antigravity/AGENTS.md" "$AGY_CONFIG/AGENTS.md"
backup_and_link "$REPO_DIR/antigravity/rules" "$AGY_CONFIG/rules"
backup_and_link "$REPO_DIR/antigravity/skills" "$AGY_CONFIG/skills"

echo "Done! Linked agent-dotfiles into $AGENTS_SKILLS and $AGY_CONFIG."
echo "If needed, copy antigravity/mcp_config.example.json to $AGY_CONFIG/mcp_config.json and adjust local paths."
