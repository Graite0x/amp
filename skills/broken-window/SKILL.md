---
name: broken-window
description: Session-start smoke test of the most recently shipped feature — revert if broken before any new work
---

# Broken Window Check

Run this at the top of every coding session, before touching new work.

Steps:

1. Read `feature_list.json`. Find the entry with `passes: true` that has the highest git-log recency (most recently flipped). Cross-reference with `git log --oneline -20` and `claude-progress.txt` "What's done" section.
2. Run `./init.sh` to bring up the dev server.
3. Using browser automation (Playwright MCP if available, else Puppeteer), execute the `steps` array of that feature exactly. Do not improvise.
4. If the feature works end-to-end: log confirmation to `claude-progress.txt` "Notes for the next session" and proceed to new work.
5. If it fails: this is the broken-window case. Do this in order:
   a. Identify the commit that shipped that feature via `git log --grep`.
   b. Revert the commit with `git revert <sha> --no-edit`.
   c. Flip that entry's `passes` back to `false` in `feature_list.json`.
   d. Add a note to `claude-progress.txt` explaining what broke and why the revert.
   e. Do NOT start new feature work this session. Fixing the broken window IS the work.

Something that was working and then broke is closer to shipped than something never built. Prioritize it.