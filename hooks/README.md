# Claude Code hooks: format every edit and protect your secret files

A hook is a command Claude Code runs itself at a set moment, every time: before Claude uses a tool (`PreToolUse`) or right after (`PostToolUse`). The model doesn't decide whether it runs. These are the files from the video, exactly as we tested them on Claude Code 2.1.337.

- `.claude/settings.json` holds one deny rule and three hooks.
- `.claude/hooks/protect-files.sh` runs before each edit or write. It exits 2 with a `Blocked:` message for `.env` files (not `.env.example`), `*.pem` and `*.key` files, `package-lock.json`, `.git/` and `secrets/`. Claude reads the message and leaves the change to you. Everything else exits 0.
- `.claude/hooks/format-file.sh` runs after each edit or write and formats that one file with your project's own Prettier. It never blocks.
- `.claude/hooks/log-interrupt.sh` runs when you stop Claude mid-turn with Esc. It writes who stopped it and which files the turn left changed to `.claude/interrupts.log`.

The deny rule `Edit(/.env)` matters as much as the hooks. A hook on `Edit|Write` only sees Claude's own file tools, not shell commands. In our run Claude tried to write to `.env` with `echo ... >> .env`. Without this rule the write went through; with it, the rule stopped it. Claude Code applies an Edit deny rule to shell commands too when it can tell they write to that file. It can't catch every possible way, so add a deny rule for each file that matters.

## How to use it

1. Copy `.claude/settings.json` into your repo, or merge its `permissions` and `hooks` into the one you have.
2. Copy the three scripts into `.claude/hooks/` and make them executable:

```
chmod +x .claude/hooks/*.sh
```

3. Change the protected names in `protect-files.sh` to your own. Not sure which files Claude should never edit in your repo? Ask the agent.
4. Type `/hooks` in Claude Code and check that all three hooks are listed.
5. Ask Claude to create `secrets/README.txt`. You should see the `Blocked:` line, and no file.

Notes:

- The `Interrupt` hook needs Claude Code 2.1.335 or later, and the hooks docs don't list it yet. On an older version, leave the `"Interrupt"` block out.
- The scripts read the JSON with `python3`, so you don't need `jq`.
- Not using JavaScript? Swap the Prettier line in `format-file.sh` for your own formatter.
- Add `.claude/interrupts.log` to your `.gitignore`.

## The video

Claude Code hooks, explained: format every edit and lock your .env
https://www.youtube.com/watch?v=iF3Jx1y8IMU
