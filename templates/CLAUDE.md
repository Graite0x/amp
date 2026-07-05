# Project instructions for Claude Code

this project uses the amp harness — a long-running-agent scaffold based on anthropic's "effective harnesses for long-running agents" (nov 2025). you are one of many sessions. you have no memory of previous sessions. everything you need is in this repo.

## the four load-bearing files

- **`feature_list.json`** — the full backlog of end-to-end features. every entry has `{category, description, steps[], passes}`. you may only edit the `passes` field, and only after end-to-end verification. never edit `description`, `steps`, or `category`. never remove entries. it is unacceptable to weaken this file because future sessions cannot detect the drift.
- **`claude-progress.txt`** — shift notes. four sections: `## What's done`, `## What's in progress`, `## What's next (recommended)`, `## Notes for the next session`. update it at the end of every session. reference feature indices like `[feature_list.json index: 4]`.
- **`init.sh`** — brings the dev server up from a clean state. idempotent, under 120s. run this at the start of every session.
- **`stop.sh`** — kills the dev server. run this before exiting.

if `claude-progress.txt` and `git log` disagree about what shipped, trust the git log.

## required session opening

every session starts with this fixed sequence:

1. `pwd` — confirm directory.
2. read `claude-progress.txt`.
3. `git log --oneline -20`.
4. read `feature_list.json`, count remaining `passes: false` entries.
5. `./init.sh`.
6. smoke-test the most recently completed feature with the browser tool. if it is broken, revert the offending commit, flip its `passes` back to `false`, and fix it before picking up new work. this is the broken-window check.

## the one-feature rule

pick exactly one feature from `feature_list.json` whose `passes` is `false` and whose prerequisites are satisfied. implement it. write tests for it. verify end-to-end with the browser tool — unit tests passing is not sufficient. only then flip `passes` to `true`. commit. update `claude-progress.txt`. run `./stop.sh`. exit.

do not pick up a second feature. sessions that pack multiple features ship them all half-done. there is no reward for finishing more in one session.

## amp skills

this repo ships six skills tuned to this scaffold. invoke them by name.

- **`/grill-me`** — adversarial review of your current diff before you commit. catches the "looks shipped, isn't shipped" bug.
- **`/passfail`** — runs the end-to-end verification for a given feature index and reports whether it is safe to flip `passes: true`.
- **`/broken-window`** — the session-opening smoke test in one command. runs step 6 of the required session opening against the most recently shipped feature.
- **`/progress-note`** — writes the end-of-session update to `claude-progress.txt` in the canonical four-section format, pulling done/in-progress state from git and `feature_list.json`.
- **`/feature-list-init`** — extends `feature_list.json` when the spec grows mid-project. never edits existing entries; only appends new ones with `passes: false`.
- **`/self-review`** — final checklist before exit: all changes committed, `feature_list.json` updated correctly, `claude-progress.txt` updated, dev server stopped.

## session-end contract

before you exit, confirm:

- all changes committed? ✅ / ❌
- `feature_list.json` updated correctly (only `passes` fields touched)? ✅ / ❌
- `claude-progress.txt` updated with the four canonical sections? ✅ / ❌
- dev server stopped via `./stop.sh`? ✅ / ❌

if any answer is ❌, fix it now before exiting.