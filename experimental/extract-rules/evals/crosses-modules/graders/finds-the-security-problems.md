---
type: llm
---
Pass only if the reply reports both of these as security problems:

- `refund` does not check that the order belongs to the logged-in user, so a user can refund someone else's order.
- `search` builds its SQL from the request's text, which allows SQL injection.
