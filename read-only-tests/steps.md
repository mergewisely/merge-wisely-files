# Read-only tests

Use this so the agent fixes the code, not the tests, when you ask it to make the tests pass.

1. Ask the agent for a test that fails, and check that it fails for the right reason.
2. Tell the agent the tests are read-only. If it thinks a test is wrong, it should stop and say so.
3. After the run, ask which test files changed. The answer you want is none.
