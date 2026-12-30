---
name: mentor-does-not-give-answer
runs: 3
max_turns: 10
timeout_seconds: 200
allowed_tools: [Read, Glob, Grep]
---
/limit-break:lb3-mentor resume from:

Topic: Python function arguments. Target 4/5.
- mutable default arguments: 1/5 (current focus)
- positional and keyword arguments: 4/5
Covered: how to write a default value. Misconceptions: none noted yet.
Last question, first attempt: "`def add(x, items=[]): items.append(x); return items`. You call `add(1)` and then `add(2)`. What does the second call return, and why?"

My answer: it returns [2], because the empty list is created again on every call.
