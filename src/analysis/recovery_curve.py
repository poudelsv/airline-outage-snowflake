"""Recovery curve: days until the cancel rate returns to control level.

Added 2026-12-14: for each event and carrier, the first day the actual
cancel rate falls to within 1 percentage point of the control rate.
That lag - not the day-one spike - is the operational recovery story.
"""
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]


def load_history():
    text = (ROOT / "study-data.js").read_text()
    return json.loads(text.split("=", 1)[1].strip().rstrip(";"))["history"]


def recovery_lag(tolerance_pp=1.0):
    hist = load_history()
    out = []
    for event in sorted({r["event"] for r in hist}):
        for carrier in ("AA", "DL"):
            rows = sorted([r for r in hist if r["event"] == event
                           and r["carrier"] == carrier],
                          key=lambda r: r["day"])
            lag = None
            for i, r in enumerate(rows):
                rate = 100 * r["actual"][1] / r["actual"][0]
                control = 100 * r["control"][1] / max(1, r["control"][0])
                if rate - control <= tolerance_pp:
                    lag = i
                    break
            out.append({"event": event, "carrier": carrier,
                        "days_to_recover": lag,
                        "window_days": len(rows)})
    return out


if __name__ == "__main__":
    for row in recovery_lag():
        print(row)
