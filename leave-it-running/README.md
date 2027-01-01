# Leave Claude Code working while you're away

A note to give Claude Code before you leave, so a question doesn't stop the work. It says what to do when something is unclear, and what has to wait for your yes.

## How to use it

1. Copy `note.txt`, fill in the job, the test and what it must not touch, and paste it into Claude Code in your project.
2. To keep Claude working until the test passes or it reaches 30 turns, send the line from `goal.txt` after the note, with your own test in it.
3. Keep the laptop awake and plugged in. Or push your commits and start the job in the cloud with `claude --cloud "your note"`.
4. When you're back, say yes or no to each step on the list, and start your review with the change that is hardest to undo.

Try it over lunch with one small job before you leave it for a whole night. `/goal` doesn't change your permission settings, so Claude still stops to ask before steps they don't allow. In auto mode it asks less often, because a second model reviews the risky steps. That doesn't guarantee safety, so keep the line in the note about steps that need your yes.

## Sources

- Addy Osmani, How to hand Claude Code bigger work: https://addyo.substack.com/p/how-to-hand-claude-code-bigger-work
- /goal (Claude Code docs): https://code.claude.com/docs/en/goal
- Cloud sessions (Claude Code docs): https://code.claude.com/docs/en/claude-code-on-the-web
- Permission modes (Claude Code docs): https://code.claude.com/docs/en/permission-modes

This repo is independent and not connected to them.

## The video

How to leave Claude Code working for hours, and come back to finished work

https://www.youtube.com/watch?v=AaDGXvEZRv4
