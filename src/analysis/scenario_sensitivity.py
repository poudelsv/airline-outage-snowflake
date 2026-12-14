"""Scenario sensitivity: which Dec 3 assumption moves the total most.

Added 2026-12-14: one-at-a-time +/-25% swings on the Base scenario inputs.
The point is honesty about the model - if one guessed input dominates,
the total is that guess wearing a suit.
"""
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]


def _total(s):
    return (s["fixed_usd"] + s["ops_usd_hr"] * s["downtime_min"] / 60
            + s["pax_hr"] * s["pax_usd"]
            + s["partner_seats"] * (s["partner_fare"] + s["partner_handling"]
                                    + s["partner_care"])
            + s["delta_capacity"] * (s["delta_handling"] + s["delta_care"]))


def sensitivity(swing=0.25):
    text = (ROOT / "study-data.js").read_text()
    scenarios = json.loads(text.split("=", 1)[1].strip().rstrip(";"))["scenarios"]
    base = next(s for s in scenarios if s["scenario"] == "Base")
    base_total = _total(base)
    rows = []
    for key, value in base.items():
        if key in ("scenario", "backup_usd_yr") or not isinstance(value, (int, float)):
            continue
        for direction in (1 + swing, 1 - swing):
            varied = dict(base)
            varied[key] = value * direction
            rows.append({"input": key,
                        "swing_pct": round((direction - 1) * 100),
                        "total_usd": round(_total(varied)),
                        "change_usd": round(_total(varied) - base_total)})
    return sorted(rows, key=lambda r: -abs(r["change_usd"]))


if __name__ == "__main__":
    for row in sensitivity():
        print(row)
