---
name: feature-list-init
description: Scans CLAUDE.md and spec files to generate a comprehensive feature_list.json covering every user-observable behavior
---

# Feature List Init

Run once per project, at the start. Reads existing docs and produces `feature_list.json` at project root.

Steps:

1. Read `CLAUDE.md`, `README.md`, any file matching `SPEC*.md` or `PRD*.md`, and the top of `package.json` / `pyproject.toml` for context.
2. Extract every user-observable behavior mentioned or implied. Aim for breadth over depth — 100+ entries for a typical web app, 30-50 for a CLI. It is better to have 200 well-scoped entries than 30 vague ones.
3. Group by category: `functional`, `ux`, `data`, `infra`. Order entries in implementation order — prerequisites first, so later agents pick from the top.
4. For each entry, write:
   ```json
   {
     "category": "functional",
     "description": "<one sentence, user-observable behavior>",
     "steps": ["<step 1 a user would take>", "<step 2>", "<verification>"],
     "passes": false
   }
   ```
5. Every entry starts with `passes: false`. Every entry.
6. If a feature's steps mention a browser-native `alert()` or `confirm()`, add `"browser_test_limited": true` — browser automation cannot see native modals.
7. Write the file, then print the entry count and category breakdown so the user can sanity-check breadth.

Do not implement any of these features. That is the coding agent's job across many later sessions.