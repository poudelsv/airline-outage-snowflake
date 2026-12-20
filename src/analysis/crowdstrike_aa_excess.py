"""CROWDSTRIKE / AA excess cancellations from the study aggregates.

Added 2026-12-19: daily excess cancellations for one event/carrier slice,
computed from study-data.js.
"""
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
EVENT = "CROWDSTRIKE"
CARRIER = "AA"


def daily():
    text = (ROOT / "study-data.js").read_text()
    history = json.loads(text.split("=", 1)[1].strip().rstrip(";"))["history"]
    rows = [r for r in history
            if r["event"] == EVENT and r["carrier"] == CARRIER]
    out = []
    for r in rows:
        sched, canc, diverted, measured, late = r["actual"]
        c_sched, c_canc = r["control"][0], r["control"][1]
        excess = round(canc - c_canc / max(1, c_sched) * sched)
        out.append({"day": r.get("day"), "scheduled": sched,
                     "cancelled": canc, "excess": excess,
                     "diverted": diverted, "late": late})
    return out


if __name__ == "__main__":
    for row in daily():
        print(row)
