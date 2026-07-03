# agent-rules

Personalized global rules for AI coding agents, managed from one repo and symlinked into place.

## What's here

| File | Purpose |
|------|---------|
| `CLAUDE.md` | Global rules for Claude Code (`~/.claude/CLAUDE.md`) |
| `AGENTS.md` | Global rules for OpenAI Codex (`~/.codex/AGENTS.md`) |
| `RTK.md` | Token-efficient shell usage rules, included by both |
| `setup.sh` | Installs symlinks/generated files into `~/.claude` and `~/.codex` |

## How it works

- **Claude Code** loads `~/.claude/CLAUDE.md` as global rules, then adds any project-level `CLAUDE.md` on top. Both are additive.
- **Codex** loads `~/.codex/AGENTS.md` as global rules, then adds any project-level `AGENTS.md` on top. Both are additive.
- `RTK.md` is referenced via `@RTK.md` in `CLAUDE.md` (Claude resolves it relative to `~/.claude/`). For Codex, `setup.sh` generates `~/.codex/AGENTS.md` with the absolute path substituted, since Codex does not support relative includes.

## Setup

```bash
bash setup.sh
```

This will:
- Symlink `CLAUDE.md` and `RTK.md` into `~/.claude/`
- Symlink `RTK.md` into `~/.codex/`
- Generate `~/.codex/AGENTS.md` with the absolute RTK path resolved

Existing files are backed up with a timestamp (`.backup.YYYYMMDD_HHMMSS`) before being replaced. Re-running is safe and idempotent.

## Updating rules

Edit any file in this repo and re-run `setup.sh`. Claude Code picks up `CLAUDE.md` changes immediately via the symlink. Codex requires re-running `setup.sh` to regenerate `~/.codex/AGENTS.md`.

## Dependencies

- [RTK](https://github.com/reachingforthejack/rtk) — token-efficient shell proxy for Claude Code
- [markitdown](https://github.com/microsoft/markitdown) — Office document reader (`uv tool install markitdown`)
