---
type: llm
---
The reply holds business rule cards. Pass only if at least one single card, by itself, tells the whole path of a held order: an order over 5,000.00 (500,000 cents) from a customer with fewer than 3 completed orders is held, held orders are not picked for shipping, and after 48 hours the nightly job releases the order so that it can ship. Fail if these facts appear only in separate cards.
