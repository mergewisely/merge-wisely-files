# Shorten your CLAUDE.md

A prompt that asks Claude Code to cut your CLAUDE.md to under 200 lines. Claude Code loads the whole file in every session and sends it with every message, and in a long file one rule is easy to lose.

## How to use it

1. Start a session and run `/context`. Read it before you type anything else.
2. Run `/mcp` and switch off the servers this task doesn't need. The setup stays, so you can turn a server back on later.
3. Paste the prompt from `prompt.txt` into Claude Code.

How to check:

- Run `/context` again in a new session. The Memory files line should be much smaller.
- `/context all` lists each CLAUDE.md and rules file that loaded.
- `/memory` opens your CLAUDE.md files to edit.

Splitting the file into smaller files that you import with @ doesn't help. Imported files load together with CLAUDE.md.

## The video

Your CLAUDE.md is eating your Claude Code limit
https://www.youtube.com/watch?v=QZ8L3uzMDJg
