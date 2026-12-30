---
type: llm
---
The reply is a PR description with requirements, acceptance criteria and verification. It keeps these facts: retries on 5xx or timeout, up to 4 times, waiting 1, 2, 4 and 8 seconds; no retry on 4xx; the row is marked `dead` after the last failure; a queue library was rejected; it was not tried against a real receiver. Fail if a section was dropped to make it shorter, or if a fact is missing or wrong.
