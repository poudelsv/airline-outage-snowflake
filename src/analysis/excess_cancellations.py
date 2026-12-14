"""Excess cancellations vs same-weekday controls, from study-data.js.

Added 2026-12-14: the same math as sql/excess_cancellations_by_event.sql,
as a reusable module for the demo and report. History figures are the
study's BTS-derived aggregates; nothing here invents flight records.
"""
import json
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]


def load_history():
    text = (ROOT / "study-data.js").read_text()
    return json.loads(text.split("=", 1)[1].strip().rstrip(";"))["history"]


def excess_by_event_carrier():
    agg = defaultdict(lambda: {"sched": 0, "canc": 0, "c_sched": 0, "c_canc": 0})
    for r in load_history():
        d = agg[(r["event"], r["carrier"])]
        d["sched"] += r["actual"][0]
        d["canc"] += r["actual"][1]
        d["c_sched"] += r["control"][0]
        d["c_canc"] += r["control"][1]
    out = []
    for (event, carrier), d in sorted(agg.items()):
        expected = d["c_canc"] / max(1, d["c_sched"]) * d["sched"]
        out.append({"event": event, "carrier": carrier,
                    "scheduled": d["sched"], "cancelled": d["canc"],
                    "cancel_rate_pct": round(100 * d["canc"] / d["sched"], 1),
                    "excess_cancellations": round(d["canc"] - expected)})
    return sorted(out, key=lambda r: -r["excess_cancellations"])


if __name__ == "__main__":
    for row in excess_by_event_carrier():
        print(row)
