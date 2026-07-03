#!/usr/bin/env bash
set -euo pipefail

REPO="$(cd "$(dirname "$0")" && pwd)"
TIMESTAMP="$(date +%Y%m%d_%H%M%S)"

backup_and_link() {
  local src="$1"
  local dst="$2"
  local dir
  dir="$(dirname "$dst")"

  mkdir -p "$dir"

  if [[ -e "$dst" && ! -L "$dst" ]]; then
    mv "$dst" "${dst}.backup.${TIMESTAMP}"
    echo "Backed up: $dst → ${dst}.backup.${TIMESTAMP}"
  fi

  ln -sf "$src" "$dst"
  echo "Linked: $dst → $src"
}

backup_and_link "$REPO/CLAUDE.md"  "$HOME/.claude/CLAUDE.md"
backup_and_link "$REPO/RTK.md"     "$HOME/.claude/RTK.md"

generate_agents() {
  local dir="$1"
  local dst="$dir/AGENTS.md"
  mkdir -p "$dir"
  if [[ -e "$dst" && ! -L "$dst" ]]; then
    mv "$dst" "${dst}.backup.${TIMESTAMP}"
    echo "Backed up: $dst → ${dst}.backup.${TIMESTAMP}"
  fi
  sed "s|@RTK\.md|@$dir/RTK.md|g" "$REPO/AGENTS.md" > "$dst"
  echo "Generated: $dst"
}

# Codex
backup_and_link "$REPO/RTK.md" "$HOME/.codex/RTK.md"
generate_agents "$HOME/.codex"

# OpenCode (also reads ~/.claude/CLAUDE.md natively — no extra step needed)
backup_and_link "$REPO/RTK.md" "$HOME/.config/opencode/RTK.md"
generate_agents "$HOME/.config/opencode"

# Pi
backup_and_link "$REPO/RTK.md" "$HOME/.pi/agent/RTK.md"
generate_agents "$HOME/.pi/agent"
