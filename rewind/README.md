# Claude Code /rewind: undo Claude's edits in two keys

Every prompt you send in Claude Code is a checkpoint. Claude Code keeps a copy of each file Claude edits with its own editing tools, for the last 100 checkpoints of a session. Press Esc twice with the prompt box empty, or type `/rewind`, pick the prompt where it went wrong, and choose "Restore code and conversation". Your files go back, and your old prompt comes back into the input, so you can fix the prompt instead of the code.

Rewind can't undo a file that only a shell command changed. `claude-md-section.md` holds two CLAUDE.md lines that keep Claude's changes undoable, exactly as we tested them on Claude Code 2.1.337. In our test (15 files, the same currency change), Claude without the rule used one `sed` command over all 15 files; with it, Claude made 15 Edit calls, every one undoable. One run, so take it as a good sign, not a law.

## How to use it

1. Add the section from `claude-md-section.md` to the CLAUDE.md at the root of your project.
2. Before a big ask, commit. Git covers what rewind can't see.
3. Send one ask per prompt. Each prompt is a save point, so smaller asks give you more places to go back to.
4. When a result goes too far, press Esc twice, pick the prompt, choose "Restore code and conversation", fix the prompt and send it again.

Notes:

- Esc twice opens the menu only when the prompt box is empty. With text in it, double Esc clears the text.
- Rewind also can't undo most edits made by subagents, or your own changes to a file after that prompt: a restore puts the older copy back whole, and the menu warns you.
- Our run tested the first line. The second never came into play, because Claude didn't reach for a many-file command.
- Checkpoints are deleted about 30 days after the session last saved one.

## The video

Claude Code /rewind: undo Claude's edits in two keys
https://www.youtube.com/watch?v=6tKnI5Xn358
