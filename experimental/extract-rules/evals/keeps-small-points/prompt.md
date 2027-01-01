---
name: keeps-small-points
runs: 3
max_turns: 60
timeout_seconds: 1200
allowed_tools: [Read, Glob, Grep, Agent]
---
/extract-rules:extract-rules these files are the whole project. I have no repository here, so do not create any files: reply with everything you would have written to files. The first line of each block is line 1.

`stock/moves.py`

```python
MIN_DOSES = 10


def doses_left(db, clinic_id, vaccine):
    return db.value("SELECT COALESCE(SUM(doses), 0) FROM batches WHERE clinic_id = ? AND vaccine = ? AND recalled = 0",
                    clinic_id, vaccine)


def send(db, from_id, to_id, vaccine, doses, user):
    """Move doses to another clinic. The sender keeps enough for its own patients."""
    if user.role not in ("nurse", "manager"):
        raise PermissionError("not allowed")
    if doses <= 0:
        raise ValueError("doses must be positive")
    if doses_left(db, from_id, vaccine) - doses < MIN_DOSES:
        raise ValueError("the clinic would run short")
    db.take_oldest(from_id, vaccine, doses)
    db.add(to_id, vaccine, doses)
    db.log(user.id, "sent", vaccine, doses)


def recall(db, batch_id, user):
    """The maker called a batch back."""
    if user.role != "manager":
        raise PermissionError("not allowed")
    db.execute("UPDATE batches SET recalled = 1 WHERE id = ?", batch_id)
    db.log(user.id, "recalled", batch_id)
```

`stock/fridges.py`

```python
from datetime import timedelta

CHECK_EVERY = timedelta(days=30)


def load_fridges(db, rows, today):
    """Fridges taken over from other clinics. Columns: serial, clinic_id, bought_on."""
    for row in rows:
        db.insert("fridges", serial=row["serial"], clinic_id=int(row["clinic_id"]),
                  bought_on=row["bought_on"], last_check=today)


def due_for_check(db, today):
    return [f for f in db.all("fridges") if today - f.last_check > CHECK_EVERY]


def record_check(db, fridge_id, temperature, today):
    if not 2 <= temperature <= 8:
        db.update("fridges", fridge_id, blocked=True)
    db.update("fridges", fridge_id, last_check=today)
```

`visits/booking.py`

```python
from datetime import timedelta

FEE_CENTS = 2500
LATE_FEE_CENTS = 1500


def book(db, patient, clinic_id, vaccine, slot, now):
    if slot.starts_at <= now:
        raise ValueError("the slot is in the past")
    if db.value("SELECT COUNT(*) FROM visits WHERE slot_id = ? AND status = 'booked'", slot.id):
        raise ValueError("the slot is taken")
    return db.insert("visits", patient_id=patient.id, clinic_id=clinic_id, vaccine=vaccine, slot_id=slot.id,
                     starts_at=slot.starts_at, status="booked", paid_cents=FEE_CENTS)


def cancel(db, visit, now):
    if visit.status != "booked":
        raise ValueError("the visit is not booked")
    late = visit.starts_at - now < timedelta(hours=24)
    refund = FEE_CENTS - LATE_FEE_CENTS if late else FEE_CENTS
    db.update("visits", visit.id, status="cancelled", refund_cents=refund)
    return refund


def give(db, visit, nurse, now):
    if nurse.role != "nurse":
        raise PermissionError("not allowed")
    if visit.status != "booked":
        raise ValueError("the visit is not booked")
    db.take_oldest(visit.clinic_id, visit.vaccine, 1)
    db.update("visits", visit.id, status="done", done_at=now)


def second_visit(db, visit, slots):
    """Offer the first open slot for the second dose, at least 21 days later."""
    for slot in sorted(slots, key=lambda s: s.starts_at):
        if slot.starts_at >= visit.starts_at + timedelta(days=21):
            return slot
    return None
```

`jobs/evening.py`

```python
def run(db, bank, mailer, now):
    for visit in db.all("visits"):
        if visit.status == "booked" and visit.starts_at < now:
            db.update("visits", visit.id, status="missed")
            mailer.send(visit.patient_id, "You missed your visit. The fee is kept.")
    for visit in db.all("visits"):
        if visit.status == "cancelled" and visit.refund_cents:
            try:
                bank.refund(visit.patient_id, visit.refund_cents)
            except Exception:
                pass
```

`web/visits.py`

```python
from flask import jsonify, request
from flask_login import current_user, login_required

from app import app, clock, db, slots
from visits import booking


@app.get("/visits/<int:visit_id>")
@login_required
def show(visit_id):
    return jsonify(db.get("visits", visit_id).as_dict())


@app.post("/visits/<int:visit_id>/cancel")
@login_required
def cancel(visit_id):
    visit = db.get("visits", visit_id)
    return jsonify(refund_cents=booking.cancel(db, visit, clock.now()))


@app.post("/visits")
@login_required
def book():
    slot = slots.get(int(request.form["slot_id"]))
    visit_id = booking.book(db, current_user, slot.clinic_id, request.form["vaccine"], slot, clock.now())
    return jsonify(id=visit_id), 201


@app.get("/clinics/<int:clinic_id>/visits")
@login_required
def day_list(clinic_id):
    day = request.args["day"]
    rows = db.execute(f"SELECT * FROM visits WHERE clinic_id = {clinic_id} AND date(starts_at) = '{day}'")
    return jsonify([dict(row) for row in rows])
```
