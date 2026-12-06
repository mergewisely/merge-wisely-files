# Rewrite referee

Use this to check a big rewrite by comparing old and new code on real inputs, so you read only what a check can't judge.

1. Record. Ask the agent to save a few thousand real inputs with the output the old code gives each one.
2. Compare. Have it write a script that runs old and new code on every saved input and lists each difference. It works until the list is empty.
3. Read the rest. Read what the check can't judge, like how the code is split up and how it handles bad input.
