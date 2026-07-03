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

backup_and_link "$REPO/RTK.md" "$HOME/.codex/RTK.md"

# Codex does not support relative @includes, so generate ~/.codex/AGENTS.md
# with @RTK.md resolved to the absolute symlinked path.
CODEX_AGENTS="$HOME/.codex/AGENTS.md"
mkdir -p "$HOME/.codex"
if [[ -e "$CODEX_AGENTS" && ! -L "$CODEX_AGENTS" ]]; then
  mv "$CODEX_AGENTS" "${CODEX_AGENTS}.backup.${TIMESTAMP}"
  echo "Backed up: $CODEX_AGENTS → ${CODEX_AGENTS}.backup.${TIMESTAMP}"
fi
sed "s|@RTK\.md|@$HOME/.codex/RTK.md|g" "$REPO/AGENTS.md" > "$CODEX_AGENTS"
echo "Generated: $CODEX_AGENTS"
