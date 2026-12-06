# Real type fixes

Use this so the agent fixes the real type problem instead of hiding it with any, a cast or an ignore comment.

1. Ask the agent to find every any, cast and ignore comment in your code and list them by file.
2. Pick one and ask it to fix the real type underneath.
3. Tell the agent to run the type check after every change and never add any, casts or ignore comments. If a type looks wrong, it should stop and say so.
