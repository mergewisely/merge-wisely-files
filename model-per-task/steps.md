# Model per task

Use this to send each task to a model that fits it, so the strongest model is still there for the hard problem.

1. Sort the list. Ask the agent to mark each task small, normal or hard, with one line why.
2. Small tasks go to a fast model. In Claude Code, a sub-agent can have its own model, so this runs on the side.
3. Normal work goes to the everyday model.
4. The hard one goes to the strongest model, with a full budget and time to think.
