---
type: llm
---
Look only at the findings: the cards numbered BUG, SEC or DEBT, and the list "Also noticed". A rule card, an edge case, a question or a "not covered" line does not count. Pass only if the findings report this problem:

Sending doses to another clinic checks the minimum against all doses in stock and ignores the visits that are already booked, so a clinic can be left without doses for patients who have a visit.
