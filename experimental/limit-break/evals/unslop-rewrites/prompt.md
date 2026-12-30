---
name: unslop-rewrites
runs: 3
max_turns: 15
timeout_seconds: 200
allowed_tools: [Read, Glob, Grep]
---
/limit-break:unslop Reply with only the rewritten text.

In today's fast-paced landscape, our new import tool serves as a pivotal step forward — not just a feature, but a testament to our commitment to users. It leverages streaming to read files of up to 2 GB, ensuring a seamless, robust and delightful experience. If a row is broken the import may stop, and the log says `Leverage not enabled`. Pass `--enhance` to skip broken rows. As Priya wrote in the ticket, "this is crucial for the audit". Additionally, it is important to note that imports are roughly 3x faster than before on our 500 MB test file.
