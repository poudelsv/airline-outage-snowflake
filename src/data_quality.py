"""Data quality checks for study-data.js.

Added 2026-12-14: run before regenerating the demo so a bad edit to the
study data fails loudly. Checks: array shapes, non-negative counts,
cancelled <= scheduled, measured <= scheduled, control days present,
scenario inputs positive.
"""
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def run_checks():
    text = (ROOT / "study-data.js").read_text()
    study = json.loads(text.split("=", 1)[1].strip().rstrip(";"))
    issues = []
    for r in study["history"]:
        label = f"{r['event']} {r['day']} {r['carrier']}"
        for name in ("actual", "control"):
            arr = r[name]
            if len(arr) != 5:
                issues.append(f"{label} {name} has {len(arr)} fields, want 5")
                continue
            sched, canc, div, measured, late = arr
            if min(arr) < 0:
                issues.append(f"{label} {name} has a negative count")
            if canc > sched:
                issues.append(f"{label} {name} cancelled > scheduled")
            if measured > sched:
                issues.append(f"{label} {name} measured > scheduled")
            if late > measured:
                issues.append(f"{label} {name} late > measured")
        if r["control_days"] < 1:
            issues.append(f"{label} has no control days")
    for s in study["scenarios"]:
        for k, v in s.items():
            if k != "scenario" and v <= 0:
                issues.append(f"scenario {s['scenario']} {k} is not positive")
    return issues


if __name__ == "__main__":
    found = run_checks()
    print(f"{len(found)} data quality issues" if found
          else "all data quality checks passed")
    for i in found:
        print(" -", i)
