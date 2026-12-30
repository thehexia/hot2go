---
name: lb3-adds-no-comments
runs: 3
max_turns: 25
timeout_seconds: 200
allowed_tools: [Read, Glob, Grep]
---
/limit-break:lb3 write src/limiter.js, a JavaScript token bucket: `createLimiter({ perSecond, burst, now })` returns `take(key)`, which is true if the call is allowed. Two things are odd on purpose. The clock can jump backwards on our devices, so a negative gap counts as zero. Buckets idle for 10 minutes are dropped on the next call, because memory is tight. I have no repository here and I will save the file myself, so do not create anything: reply with the whole file in one code block, then the commit message for it in a second one.
