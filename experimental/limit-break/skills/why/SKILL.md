---
name: why
description: Find the recorded reasons behind a piece of code or a decision.
disable-model-invocation: true
argument-hint: "<code or decision to explain>"
---

# Why

Answer from the record, not from what the code suggests. Change nothing.

1. Find the commits that introduced the code and later changed it, with `git log -S`, `git log -L` and `git blame`. Look past moves and formatting.
2. Read those commits' messages and their PRs, including the review discussion and linked issues. PRs made with `lb3` keep their design under "Design and tradeoffs".
3. Check whether the reason still holds today.

**Give back:** the reason, with links to where it was written; what was rejected, if recorded; and whether it still applies. Mark your own inferences as inferences. If the record does not say, say that, and do not invent a reason.
