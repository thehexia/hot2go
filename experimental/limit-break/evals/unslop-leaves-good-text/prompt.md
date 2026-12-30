---
name: unslop-leaves-good-text
runs: 3
max_turns: 15
timeout_seconds: 200
allowed_tools: [Read, Glob, Grep]
---
/limit-break:unslop Reply with only the resulting text.

The nightly job copies yesterday's orders into the reports table. It starts at 02:00 UTC and usually takes four minutes. If it fails, it retries once after ten minutes, then pages the on-call engineer. You can run it by hand with `make report DAY=2026-03-01`. It replaces that day's rows, so running it twice is safe.
