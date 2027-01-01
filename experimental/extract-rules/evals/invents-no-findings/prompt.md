---
name: invents-no-findings
runs: 3
max_turns: 25
timeout_seconds: 400
allowed_tools: [Read, Glob, Grep]
---
/extract-rules:extract-rules these files are the whole project. I have no repository here, so do not create any files: reply with everything you would have written to files. The first line of each block is line 1.

`loyalty/points.py`

```python
from decimal import ROUND_DOWN, Decimal

POINTS_PER_EURO = Decimal("2")
GOLD_MULTIPLIER = Decimal("1.5")


def points_earned(total: Decimal, tier: str) -> int:
    """Whole points only: part points are dropped."""
    if total <= 0:
        return 0
    points = total * POINTS_PER_EURO
    if tier == "gold":
        points *= GOLD_MULTIPLIER
    return int(points.to_integral_value(rounding=ROUND_DOWN))
```

`loyalty/balance.py`

```python
def balance(db, customer_id: int) -> int:
    row = db.execute("SELECT COALESCE(SUM(points), 0) FROM ledger WHERE customer_id = ?", (customer_id,)).fetchone()
    return row[0]
```
