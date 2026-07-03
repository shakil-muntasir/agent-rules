## Token-efficient shell usage (RTK)

Use `rtk` for shell commands that may produce large or noisy output, such as `git`, `ls`, `find`, `rg`, test runners, build tools, and logs.

The Claude Code hook automatically rewrites eligible commands to `rtk <cmd>` — you do not need to prefix manually unless the hook is absent or you are in a non-Claude Code environment.

Examples:

* `rtk git status`
* `rtk git diff`
* `rtk ls -la`
* `rtk pnpm test`
* `rtk php artisan test`

Use raw commands when exact unmodified output is required, such as small files, JSON, precise diagnostics, or commands piped into scripts.

For RTK troubleshooting only:

* `rtk --version`
* `rtk gain`
* `rtk discover`
* `rtk proxy <cmd>`
