---
type: llm
---
The reply contains a commit message. The commit message gives both reasons: a negative time gap counts as zero because the clock can jump backwards, and idle buckets are dropped because memory is limited. Fail if either reason is missing from the commit message, even if it appears elsewhere.
