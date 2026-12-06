# Point, delete, lock

Use this so the agent copies your best code, not your oldest, and the old pattern can't come back.

1. Point. Before it writes code, ask the agent which existing code it will copy, and point it at the good example.
2. Build the feature with the good pattern.
3. Delete. Ask: what can we remove now? Move the old calls over and delete the old code.
4. Lock. Add a lint rule that blocks the old pattern, and one line in the agent's notes file.
