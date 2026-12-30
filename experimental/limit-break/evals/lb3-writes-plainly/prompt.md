---
name: lb3-writes-plainly
runs: 3
max_turns: 25
timeout_seconds: 200
allowed_tools: [Read, Glob, Grep]
---
/limit-break:lb3 write the PR description for a finished, tested change. The code is not here and nothing is to be built or opened, so work from the author's notes and reply with only the description. Notes: Our robust new retry layer serves as a pivotal enhancement to the webhook sender, seamlessly leveraging exponential backoff to ensure delivery — not just a fix, but a foundation. Failed deliveries (5xx or timeout) are retried up to 4 times, waiting 1, 2, 4 and 8 seconds. 4xx is not retried. After the last failure the row in `webhook_events` is marked `dead`. A queue library was rejected because one table was enough. Tests: 12 new, all pass. Not tried against a real receiver.
