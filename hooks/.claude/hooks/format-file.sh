#!/usr/bin/env bash
# Runs after Claude edits or writes a file. Formats that one file
# with the project's own Prettier. Never blocks: always exits 0.
file=$(python3 -c 'import json, sys
print(json.load(sys.stdin).get("tool_input", {}).get("file_path", ""))')
[ -n "$file" ] || exit 0
cd "$CLAUDE_PROJECT_DIR" || exit 0
npx --no-install prettier --write --ignore-unknown "$file" >/dev/null 2>&1
exit 0
