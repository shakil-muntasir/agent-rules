# agent-rules

Personalized global rules for AI coding agents, managed from one repo and symlinked into place.

## What's here

| File | Purpose |
|------|---------|
| `CLAUDE.md` | Global rules for Claude Code (`~/.claude/CLAUDE.md`) |
| `AGENTS.md` | Global rules for Codex, OpenCode, and Pi |
| `RTK.md` | Token-efficient shell usage rules, included by both |
| `setup.sh` | Installs symlinks/generated files for all supported harnesses |

## Supported harnesses

| Harness | Global rules path | How |
|---------|-------------------|-----|
| Claude Code | `~/.claude/CLAUDE.md` | Symlink |
| Codex | `~/.codex/AGENTS.md` | Generated |
| OpenCode | `~/.config/opencode/AGENTS.md` | Generated (also reads `~/.claude/CLAUDE.md` natively) |
| Pi | `~/.pi/agent/AGENTS.md` | Generated |

Global rules are additive — project-level `CLAUDE.md` / `AGENTS.md` layer on top.

`RTK.md` is referenced via `@RTK.md` in `CLAUDE.md` (Claude resolves it relative to `~/.claude/`). For all other harnesses, `setup.sh` generates the `AGENTS.md` with the absolute RTK path substituted, since they do not support relative includes.

## Setup

Clone the repo as a hidden directory in your home folder — you rarely need to touch it directly:

```bash
git clone https://github.com/shakil-muntasir/agent-rules.git ~/.agent-rules
cd ~/.agent-rules
bash setup.sh
```

The script skips any harness that isn't installed and prints a warning instead of failing. Existing files are backed up with a timestamp (`.backup.YYYYMMDD_HHMMSS`) before being replaced. Re-running is safe and idempotent.

## Updating rules

Edit any file in this repo and re-run `setup.sh`. Claude Code picks up `CLAUDE.md` changes immediately via the symlink. All other harnesses require re-running `setup.sh` to regenerate their `AGENTS.md`.

## Dependencies

- [RTK](https://github.com/reachingforthejack/rtk) — token-efficient shell proxy for Claude Code
- [markitdown](https://github.com/microsoft/markitdown) — Office document reader (`uv tool install markitdown`)
