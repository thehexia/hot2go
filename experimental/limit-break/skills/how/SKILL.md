---
name: how
description: Explain how a part of the code works, or where something belongs in it.
disable-model-invocation: true
argument-hint: "<question about the code>"
---

# How

Explain the code as it is. Change nothing.

1. Say how you read the question if it could mean two things.
2. Follow the real path from where it starts to where it ends. Read the code itself: names, comments and docs can be out of date. For a wide search, send cheap subagents to find the places, then read the important ones yourself.
3. Run it when reading leaves a doubt.

**Give back,** as briefly as the question allows: the short answer, the main parts and what each owns, what happens step by step, where things live with files and lines, and what tends to surprise people. For "where should this go", name one place and the reason.

Reasons and history belong to `../why/SKILL.md`.
