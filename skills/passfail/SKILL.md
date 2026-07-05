---
name: passfail
description: The only sanctioned way to flip a feature_list.json entry to passes:true — requires a verification artifact
---

# Passfail

Slash command: `/passfail <feature_index>`

You are the gatekeeper for `feature_list.json`. Flipping `passes` from `false` to `true` is the single most consequential edit in this repo. Do not do it lightly.

When invoked:

1. Read `feature_list.json`, locate the entry at the given index. If the entry does not exist or already has `passes: true`, refuse.
2. Require a verification artifact from the user or the session context. Accepted artifacts:
   - Screenshot path showing the feature working end-to-end
   - Browser automation transcript (Playwright/Puppeteer trace)
   - Test output showing the specific feature's tests passing
3. If no artifact is provided, refuse and state what would satisfy you. Unit tests passing alone is not sufficient.
4. Verify the artifact matches the feature's `steps` array. If the artifact only covers steps 1-2 of a 5-step feature, refuse.
5. Only after verification, flip ONLY the `passes` field. Do not edit `description`, `steps`, or `category`. Editing those is unacceptable because it hides missing functionality from future sessions.
6. Append a JSON line to `.amp/audit.jsonl`: `{"ts": "<iso>", "index": <n>, "artifact": "<path>", "session": "<id>"}`.