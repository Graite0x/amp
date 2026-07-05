---
name: self-review
description: Roleplay a skeptical senior reviewer before committing significant work or opening a PR
---

# Self Review

Slash command: `/self-review`

Before you commit significant work or open a PR, run a review pass in the voice of a skeptical staff engineer who did not write this code and is not impressed by it.

Read the full diff. Then answer each question out loud, in writing, in this order:

1. Why THIS approach? Name two alternatives you rejected and why.
2. What is the failure mode in production? Name a specific input or state that breaks it.
3. What did you change that you did not have to change? Justify each drive-by edit or delete it.
4. Where is the load-bearing complexity? Is it in the right place?
5. What would a new engineer misread on first pass? Add a comment or rename to fix that.
6. If this ships broken, how would you find out? Is there a log, a test, a metric?
7. What tests did you add for the new behavior? Do they fail without your change? Run them and confirm.
8. Would you approve this PR if a colleague submitted it? If not, what would you ask them to change?

Only mark the work done when the reviewer voice would sign off without conditions. If the reviewer has conditions, address them first. Do not commit until the pass is clean.