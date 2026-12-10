#!/usr/bin/env bash
# Runs when you stop Claude mid-turn. Writes who stopped it, why,
# and which files the turn left changed. Needs python3 and git.
log="$CLAUDE_PROJECT_DIR/.claude/interrupts.log"
who=$(python3 -c 'import json, sys
d = json.load(sys.stdin)
print(d.get("source", "?"), d.get("reason", "?"), d.get("via", "-"))')
{
  echo "$(date '+%Y-%m-%d %H:%M') $who"
  git -C "$CLAUDE_PROJECT_DIR" status --short 2>/dev/null | sed 's/^/  /'
} >> "$log"
exit 0
