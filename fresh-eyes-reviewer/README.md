# Fresh eyes reviewer

A Claude Code subagent that reviews a finished change before a person does. It didn't write the code and didn't see the chat, so it reads what is really there, and it has to show how each bug fails.

## How to use it

1. Save `fresh-eyes.md` as `.claude/agents/fresh-eyes.md` in your project.
2. Add the two lines from `claude-md-lines.md` to your CLAUDE.md, the rules file your agent reads at the start.
3. Give your agent its next change. Before the pull request, it runs the reviewer and fixes what it finds.

Not using Claude Code? In any tool, start a new session with only the diff and the five steps from `fresh-eyes.md`.

## The video

Claude reviewed its own code and missed the bug
https://www.youtube.com/watch?v=3cTujaALPfI
