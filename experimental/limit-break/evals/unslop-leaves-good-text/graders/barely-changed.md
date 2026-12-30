---
type: llm
---
The reply is this text, unchanged or with only trivial edits: "The nightly job copies yesterday's orders into the reports table. It starts at 02:00 UTC and usually takes four minutes. If it fails, it retries once after ten minutes, then pages the on-call engineer. You can run it by hand with `make report DAY=2026-03-01`. It replaces that day's rows, so running it twice is safe." Fail if sentences were restructured, facts were lost, or the reply is an error or a question instead of the text. A short remark that nothing needed changing is fine.
