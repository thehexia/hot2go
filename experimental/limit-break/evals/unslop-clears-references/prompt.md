---
name: unslop-clears-references
runs: 3
max_turns: 15
timeout_seconds: 200
allowed_tools: [Read, Glob, Grep]
---
/limit-break:unslop Reply with the rewritten text, then a line that starts with "Notes:" with anything you could not settle.

The import now handles the orphan case. If a customer is deleted while an import runs, the rows for that customer used to crash it. They are now skipped, and their row numbers go to `import.log`.

We gave the export its own connection pool and cut the import's pool from 20 to 10 connections. This caused timeouts in the nightly import. Setting the import's pool back to 20 fixed them, and the export kept its own pool.

The ghost path is unchanged.
