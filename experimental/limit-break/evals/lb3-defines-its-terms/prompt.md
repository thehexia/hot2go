---
name: lb3-defines-its-terms
runs: 3
max_turns: 25
timeout_seconds: 200
allowed_tools: [Read, Glob, Grep]
---
/limit-break:lb3 write the PR description, with a title, for a finished, tested change. The code is not here and nothing is to be built or opened, so work from the author's notes and reply with only the title and description. Notes: Fixed the zombie path. My name for it: a job whose worker died, but whose row in `jobs` still says `running`, so nobody ever retries it. Went with option B: a sweep every minute that sets the row back to `queued` when `heartbeat_at` is older than 5 minutes. Option A was a database lock held by the worker, dropped because our connection pooler kills long sessions. Tests: 6 new, all pass. Honestly pretty happy with it, checked it very carefully. Not tried under production load.
