---
name: unslop-cuts-staging
runs: 3
max_turns: 15
timeout_seconds: 200
allowed_tools: [Read, Glob, Grep]
---
/limit-break:unslop Reply with only the rewritten text.

Honestly, the export was slow. Here's the thing: it opened a new connection for every row.

The fix? One shared connection.

That's it.

To be clear, imports are unchanged. I've carefully verified the numbers and can confidently say that a 10,000-row export now takes 4 seconds, down from 90. The message `Honestly, no rows` stays as it was.
