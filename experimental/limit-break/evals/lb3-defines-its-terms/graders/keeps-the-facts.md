---
type: llm
---
The reply is a PR title and description that keeps these facts: a job whose worker died stayed `running` in `jobs` and was never retried; a sweep every minute sets it back to `queued` when `heartbeat_at` is older than 5 minutes; a database lock held by the worker was rejected because the connection pooler ends long sessions; 6 new tests pass; it was not tried under production load. Fail if a fact is missing or wrong.
