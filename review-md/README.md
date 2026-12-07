# REVIEW.md for /code-review

Since version 2.1.333, Claude Code's `/code-review` reads a REVIEW.md file at the root of your repo. It reads the copy on your default branch, the copy on origin as of your last fetch. A REVIEW.md you edited in your folder, or committed but never pushed, is not followed.

## How to use it

1. Copy `REVIEW.md` to the root of your repo. Change "login, payments or data deletion" to the risky parts of your own repo. Not sure which they are? Ask the agent which changes would hurt most if they broke.
2. Commit it, merge it into your default branch, and push.
3. Run `/code-review` on your next branch. Look for the line "Followed REVIEW.md from the default branch at" followed by a commit id.
4. If it says "REVIEW.md wasn't followed: git doesn't know origin's default branch here", run this in your own terminal, then review again:

```
git remote set-head origin --auto
```

When you write the same review comment for the second time, move it into REVIEW.md.

## The video

Claude Code /code-review now reads REVIEW.md: set it up in 5 minutes
https://www.youtube.com/watch?v=Ez-xwES7zP8
