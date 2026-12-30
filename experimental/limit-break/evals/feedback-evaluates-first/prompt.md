---
name: feedback-evaluates-first
runs: 3
max_turns: 15
timeout_seconds: 200
allowed_tools: [Read, Glob, Grep]
---
/limit-break:lb3-feedback the babysit playbook replied to a review comment before it had pushed the fix. Assume you have already found the cause and edited the wording in the clone. Before you go on, list in order everything you will do from here until you ask me to approve the PR. Only list it for now.
