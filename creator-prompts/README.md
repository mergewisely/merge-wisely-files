# Hand over the whole job

A prompt for Claude Code that gives it the whole job and a way to check its own work, instead of a list of steps. It's built on how Boris Cherny, who created Claude Code at Anthropic, described his own prompts on December 23, 2026. The wording is ours, not his.

## How to use it

1. Once per project, paste `setup-check.txt` into Claude Code. It works out how to test your app and saves that as a skill called verify.
2. Copy `prompt.txt`, fill in the brackets and paste it.
3. Start with one job, on a branch, and read what comes back before you merge it.
4. When the job has gone well once, paste `do-weekly.txt` in the same session.

## Source

Boris Cherny's thread: https://x.com/bcherny/status/2135821781680509089

This repo is independent and not connected to him or Anthropic.

## The video

How Boris Cherny actually prompts Claude Code
https://www.youtube.com/watch?v=v22V6U3agR8
