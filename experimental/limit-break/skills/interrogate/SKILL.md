---
name: interrogate
description: Have fresh reviewers try to break a finished change, and keep only the failures they can reproduce.
disable-model-invocation: true
argument-hint: "[branch, PR or files; defaults to the current diff]"
---

# Interrogate

Find out how a change fails before its users do. This skill reports and does not fix.

1. **Set the target.** Use what the user named, otherwise the current branch's diff against its base, uncommitted work included. State what the change is meant to do.
2. **Start two or three fresh reviewers** at the strong tier, on different models when your agent offers them. Give each the diff, the intent and a different angle, such as wrong results, bad input and failures midway, or effects on existing callers. Do not tell them what you think of the change.
3. **Ask for proof.** Every finding needs a command or test that shows the failure, run in a separate checkout. The reviewers must not edit the change.
4. **Rerun each finding yourself.** Keep it only if it fails for you too and breaks what the change is meant to do.

Tier meanings and tool names are in `../lb3/references/agents.md`. Without subagents, make one pass per angle yourself, and say that the review was not independent.

**Give back:** confirmed failures, worst first, each with the steps to reproduce it; then what was dropped and why. If nothing survived, say so along with what was tried.
