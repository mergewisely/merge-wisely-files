# Compact instructions

A short CLAUDE.md section that tells Claude Code what to keep when it sums up a long session. Since December 1, 2026, Claude Code writes that summary much sooner, and a summary often keeps what you did but loses why.

## How to use it

1. Put the rules that matter in the CLAUDE.md at the root of your project. For example, one line: `- Don't change payments.ts.`
2. Add the section from `claude-md-section.md` to the same file.

Claude Code reads CLAUDE.md at the start and again after every summary, so a rule in the file survives. A rule you only said in the chat may not.

Extra commands:

- `/autocompact` shows where the summary happens.
- `/autocompact 1M` goes back to about a million tokens (long sessions cost more).
- `/compact keep the payments rule` sums up now and says what to keep.

## The video

Claude Code now forgets sooner. Here's the fix.
https://www.youtube.com/watch?v=uurib_JEi0k
