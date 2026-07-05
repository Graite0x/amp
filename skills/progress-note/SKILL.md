---
name: progress-note
description: Enforces the canonical claude-progress.txt format at session end — rejects notes missing the 4 required headers
---

# Progress Note

Run this at the end of every session before exiting. Never skip it.

Required format for `claude-progress.txt`:

```
# Project: <name>
# Last updated: <ISO timestamp> by session <UUID>

## What's done
- <description> [feature_list.json index: N]

## What's in progress
- <description> [feature_list.json index: N]
  Status: <one paragraph>
  Files touched this session: <list>
  Known open issues: <list>

## What's next (recommended)
- <description> [feature_list.json index: N]
  Reason: <why this one>

## Notes for the next session
<free-form prose>
```

Validation rules — refuse to write the file unless all pass:

1. All four `##` headers present, exact spelling: "What's done", "What's in progress", "What's next (recommended)", "Notes for the next session".
2. Every bullet under "What's done" and "What's in progress" ends with `[feature_list.json index: N]`. Verify N exists in the JSON.
3. Header block includes ISO timestamp and session identifier.
4. "What's in progress" entries include Status, Files touched, and Known open issues sub-lines.

If claude-progress.txt and git log disagree about what was done, git log wins. Rewrite the file to match reality.