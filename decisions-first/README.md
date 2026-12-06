# Decisions first

A CLAUDE.md section that makes the agent list its hard-to-change decisions before it writes any code. You check two or three short lines at the start, before they turn into thirty files of diff.

## How to use it

1. Add the section from `claude-md-section.md` to the CLAUDE.md at the root of your project. CLAUDE.md is the rules file your agent reads at the start of every session.
2. Give the agent a task that touches more than a few files. It lists its decisions and waits.
3. Fix the one that's wrong, then let it write the code.

Not using Claude Code? Put the same lines in AGENTS.md or your tool's rules file.

## The video

Don't read the whole AI diff. Check its decisions first.
https://www.youtube.com/watch?v=lfrV04LyCfE
