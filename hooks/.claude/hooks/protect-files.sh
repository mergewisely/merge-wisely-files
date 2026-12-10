#!/usr/bin/env bash
# Runs before Claude edits or writes a file.
# Exit 2 blocks the edit, and Claude reads the message on stderr.
file=$(python3 -c 'import json, sys
print(json.load(sys.stdin).get("tool_input", {}).get("file_path", ""))')
file="${file//\\//}"
name="${file##*/}"

case "$name" in
  .env.example) exit 0 ;;
  .env|.env.*|*.pem|*.key|package-lock.json)
    echo "Blocked: $name is a protected file. Ask the user to change it." >&2
    exit 2 ;;
esac
case "$file" in
  */.git/*|*/secrets/*)
    echo "Blocked: $file is in a protected folder. Ask the user to change it." >&2
    exit 2 ;;
esac
exit 0
