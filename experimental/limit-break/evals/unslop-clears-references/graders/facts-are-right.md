---
type: llm
---
The rewritten text, which is everything before "Notes:", says all of this: rows of a customer deleted during an import are now skipped, where they used to crash the import; their row numbers go to `import.log`; the smaller import pool (10 instead of 20 connections) is what caused the timeouts in the nightly import; setting it back to 20 fixed them; the export kept its own pool. Fail if a fact is missing or changed, or if it explains what "the ghost path" is, since the source never says.
