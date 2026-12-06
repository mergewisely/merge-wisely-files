# Handoff note

A one-line prompt for Claude Code to use before a long break. The prompt cache stays warm for one hour on a Claude subscription and five minutes with an API key. After that, your next message reads the whole conversation again at full price. A short note and a fresh session avoid that.

## How to use it

1. Before you step away, paste the prompt from `prompt.txt` into Claude Code.
2. When you come back, type `/clear`. It starts an empty session and costs nothing.
3. Then ask Claude to read handoff.md and continue with the next step.

Forgot the note? Run `/clear` anyway and write three lines yourself: the goal, what's done, what's next.

How to check:

- `/usage` shows a "Prompt cache (main)" line. It ends with warm or cold.
- `/rename` before `/clear` gives the old session a name, so `/resume` can find it later.

## The video

Claude Code costs 10x more after a break. Do this instead.
https://www.youtube.com/watch?v=iG-77jdfPws
