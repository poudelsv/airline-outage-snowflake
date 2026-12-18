"""CROWDSTRIKE / DL summary from the study aggregates.

Added 2026-12-18: window totals and excess cancellations for one
event/carrier slice, computed from study-data.js.
"""
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
EVENT = "CROWDSTRIKE"
CARRIER = "DL"


def summary():
    text = (ROOT / "study-data.js").read_text()
    history = json.loads(text.split("=", 1)[1].strip().rstrip(";"))["history"]
    rows = [r for r in history
            if r["event"] == EVENT and r["carrier"] == CARRIER]
    sched = sum(r["actual"][0] for r in rows)
    canc = sum(r["actual"][1] for r in rows)
    c_sched = sum(r["control"][0] for r in rows)
    c_canc = sum(r["control"][1] for r in rows)
    excess = round(canc - c_canc / max(1, c_sched) * sched)
    return {"event": EVENT, "carrier": CARRIER, "days": len(rows),
             "scheduled": sched, "cancelled": canc,
             "cancel_rate_pct": round(100 * canc / sched, 1),
             "control_rate_pct": round(100 * c_canc / max(1, c_sched), 1),
             "excess_cancellations": excess}


if __name__ == "__main__":
    print(summary())
