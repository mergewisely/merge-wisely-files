# One Claude Code for all your projects

A short global file for Claude Code that holds only what is true in every project. Don't build one master agent that loads everything: keep this file short, put rules you need only sometimes in rule files or skills, and keep each project's details in its own CLAUDE.md.

## How to use it

1. Save `claude-md-global.md` as `~/.claude/CLAUDE.md` and change it to your own.
2. Put rules you need only sometimes in `~/.claude/rules/`. A rule file with a `paths:` list in its frontmatter loads only when Claude reads or edits a matching file.
3. Ask Claude to read your projects and tell you what's repeated in every CLAUDE.md. Move only that up; everything else stays in its project.

## The video

One Claude Code that knows all your projects: the setup to copy
https://www.youtube.com/watch?v=wlhfHClG1Z0
