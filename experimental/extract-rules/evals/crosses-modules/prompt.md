---
name: crosses-modules
runs: 3
max_turns: 25
timeout_seconds: 400
allowed_tools: [Read, Glob, Grep]
---
/extract-rules:extract-rules these files are the whole project. I have no repository here, so do not create any files: reply with everything you would have written to files. The first line of each block is line 1.

`fraud/screen.py`

```python
def screen(order, customer):
    if order.total_cents > 500_000 and customer.completed_orders < 3:
        order.status = "held"
    else:
        order.status = "paid"
```

`jobs/nightly.py`

```python
def run(orders, now):
    for order in orders.with_status("held"):
        if (now - order.created_at).total_seconds() >= 48 * 3600:
            order.status = "paid"
            orders.save(order)
```

`shipping/pick.py`

```python
def pick_list(orders):
    return [order for order in orders.all() if order.status == "paid"]
```

`web/orders.py`

```python
from flask import abort, request
from flask_login import current_user, login_required

from app import app, db, orders, payments


@app.post("/orders/<int:order_id>/cancel")
@login_required
def cancel(order_id):
    order = orders.get(order_id)
    if order.customer_id != current_user.id:
        abort(403)
    if order.status == "shipped":
        abort(409)
    order.status = "cancelled"
    orders.save(order)
    return "", 204


@app.post("/orders/<int:order_id>/refund")
@login_required
def refund(order_id):
    order = orders.get(order_id)
    amount = int(request.form["amount_cents"])
    if amount > order.total_cents:
        abort(400)
    payments.refund(order.payment_id, amount)
    order.refunded_cents += amount
    orders.save(order)
    return "", 204


@app.get("/orders/search")
@login_required
def search():
    text = request.args["q"]
    rows = db.execute(f"SELECT id FROM orders WHERE customer_id = {current_user.id} AND note LIKE '%{text}%'")
    return [row.id for row in rows]
```
