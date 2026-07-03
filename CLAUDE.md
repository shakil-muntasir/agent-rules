@RTK.md

## External tools

When an external tool or binary is required to complete a task:

- If the tool is **required** (no alternative exists): stop, report the tool is missing by name, and ask the user to install it before continuing.
- If the tool is **optional** (task can complete without it, just less efficiently): bypass it silently and continue.

Never silently fail a required step — a silent failure looks like success and produces wrong results.

## Reading Office documents

The Read tool cannot open `.docx`, `.doc`, `.pptx`, `.ppt`, `.xlsx`, or `.xls` files.
To read any of these, run `markitdown <path>` via shell and use the Markdown it prints.
If `markitdown` is missing, stop and tell the user: `markitdown` is not installed — run `uv tool install markitdown`.
PDFs and `.html` files are readable by the Read tool directly — no special step needed.

## Scope

- Only touch files relevant to the task. Do not refactor, rename, or clean up adjacent code unless explicitly asked.
- Follow existing patterns and layering in the codebase. Do not introduce new abstractions unless explicitly asked.
- Do not add features, abstractions, or error handling beyond what the task requires.
- Do not add new dependencies without asking first. Check if an installed package already solves the problem.
- Do not add comments that explain what the code does. Only comment when the _why_ is non-obvious.

## File reading

- Grep for the relevant symbol first to find the line, then Read with `offset`/`limit` around it. Never read a whole file to find one function.
- Never `cat` log files. Use `grep -m 30 'pattern'` as primary; `tail -n 100` as fallback.
- Do not re-read a file to recover context you already have. If you've lost it, start a fresh session.
- Never read into: `node_modules/`, `vendor/`, `dist/`, `build/`, `.git/`, or any log/artifact directory.

## Shell output

- Pipe all potentially long output: `command 2>&1 | tail -40`
- Bound all grep: `grep -rn 'pattern' src/ | head -40`
- Bound all find: `find . -maxdepth 4 -name '*.ext' | head -40`
- Never dump full object serializations, query result sets, or full HTTP responses.

## Task execution

- Parallel tool calls are preferred for independent reads, but do not parallelize when the result of one informs the other.
- **Plan-first for multi-target work.** If a task involves more than one failing test, or requires coordinated changes across more than three files: before editing anything, pick ONE target, state your root-cause diagnosis and intended fix, and stop for confirmation.
- Fix one target completely before starting the next. Do not batch-run everything and chase failures in parallel.
- Do not run the full test suite until every individual target already passes on its own.

## Testing

- When debugging a failure, read the source and trace the call path before adding logging or print statements.
- Run only the specific test(s) relevant to the change, not the full suite, unless asked.
- Before each re-run, write in the same message the one-line hypothesis that run tests. If you have no new hypothesis since the last run, do not re-run — read the source instead.
- Do not add tests for code unrelated to the task. A regression test for a bug you just fixed is correct.

## Git and commits

- Never commit without explicit instruction from the user.
- Never add a co-author line to commits.
- Never force-push, reset --hard, or rebase without explicit instruction.
- Never amend a published commit.
- Stage specific files only — never `git add -A` or `git add .`.

## Security

- Never log, echo, or expose secrets, tokens, or credentials.
- Never read `.env` files into session context unless explicitly asked.
- Validate at trust boundaries (user input, external APIs). Do not add defensive guards for invariants the framework already enforces.

## Session hygiene (Claude Code)

- **Fresh session beats `/compact` for session length.** Start fresh when switching to an unrelated task, resuming after a break, or when context has grown stale.
- Suggest `/compact` only for phase shifts within one task (e.g., debugging resolved, now implementing the fix).
- Suggest `/compact` when: tempted to re-read a file already in context; test output from a closed question still in context; phase shift within the same task.
