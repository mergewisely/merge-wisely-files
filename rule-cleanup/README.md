# Clean out the rules Claude made for itself

A prompt that makes Claude Code list every rule it has saved about you, say where each one came from, and wait for your decision.

## How to use it

1. Type `/memory` in Claude Code and open the auto memory folder. If there are only a few notes, read them yourself.
2. If there are many, paste `prompt.txt` into Claude Code in your project. It shows a list and changes nothing.
3. Say which rules to keep, reword or delete.
4. Add the lines from `claude-md-lines.txt` to your CLAUDE.md, so Claude asks before it saves a new rule.

If a rule protects something you can't get back, like customer data or a live site, keep it and write it in your CLAUDE.md yourself.

## Sources

Sholto Douglas on Opus 5.6, quoted by Simon Willison: https://simonwillison.net/2026/Dec/26/sholto-douglas/
How Claude remembers your project (Claude Code docs): https://code.claude.com/docs/en/memory

This repo is independent and not connected to them.

## The video

Claude Code makes its own rules about you. Here's how to clean them out
https://www.youtube.com/watch?v=FxrbKRuEcsM
