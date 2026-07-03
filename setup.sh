#!/usr/bin/env bash
set -euo pipefail

REPO="$(cd "$(dirname "$0")" && pwd)"
TIMESTAMP="$(date +%Y%m%d_%H%M%S)"

backup_and_link() {
  local src="$1"
  local dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [[ -e "$dst" && ! -L "$dst" ]]; then
    mv "$dst" "${dst}.backup.${TIMESTAMP}"
    echo "Backed up: $dst → ${dst}.backup.${TIMESTAMP}"
  fi
  ln -sf "$src" "$dst"
  echo "Linked: $dst → $src"
}

generate_agents() {
  local dir="$1"
  local dst="$dir/AGENTS.md"
  if [[ -e "$dst" && ! -L "$dst" ]]; then
    mv "$dst" "${dst}.backup.${TIMESTAMP}"
    echo "Backed up: $dst → ${dst}.backup.${TIMESTAMP}"
  fi
  sed "s|@RTK\.md|@$dir/RTK.md|g" "$REPO/AGENTS.md" > "$dst"
  echo "Generated: $dst"
}

# Check if a harness config dir exists before setting it up.
# If the dir is missing, check whether the binary is installed and warn accordingly.
setup_harness() {
  local name="$1"
  local binary="$2"
  local dir="$3"

  if [[ ! -d "$dir" ]]; then
    if command -v "$binary" &>/dev/null; then
      echo "Warning: $name config dir not found at $dir"
      echo "  '$binary' is installed — verify with: $binary --version"
      echo "  Create the config dir and re-run setup.sh."
    else
      echo "Warning: $name is not installed ('$binary' not found). Skipping."
      echo "  Once installed, re-run setup.sh."
    fi
    return
  fi

  backup_and_link "$REPO/RTK.md" "$dir/RTK.md"
  generate_agents "$dir"
}

# Claude Code — symlinks CLAUDE.md + RTK.md (no AGENTS.md generation needed)
if [[ -d "$HOME/.claude" ]]; then
  backup_and_link "$REPO/CLAUDE.md" "$HOME/.claude/CLAUDE.md"
  backup_and_link "$REPO/RTK.md"    "$HOME/.claude/RTK.md"
elif command -v claude &>/dev/null; then
  echo "Warning: Claude Code config dir not found at $HOME/.claude"
  echo "  'claude' is installed — verify with: claude --version"
  echo "  Create the config dir and re-run setup.sh."
else
  echo "Warning: Claude Code is not installed ('claude' not found). Skipping."
  echo "  Once installed, re-run setup.sh."
fi

# Codex
setup_harness "Codex"    "codex"     "$HOME/.codex"

# OpenCode (also reads ~/.claude/CLAUDE.md natively — no extra step needed)
setup_harness "OpenCode" "opencode"  "$HOME/.config/opencode"

# Pi
setup_harness "Pi"       "pi"        "$HOME/.pi/agent"
