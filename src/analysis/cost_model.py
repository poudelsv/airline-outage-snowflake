"""December 3 scenario cost model (Low / Base / High).

Added 2026-12-14: every input is a documented assumption in study-data.js
(synthetic amounts and seat assumptions) - this sizes the backup-system
decision, it does not state what Delta actually spent.
"""
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]


def load_scenarios():
    text = (ROOT / "study-data.js").read_text()
    return json.loads(text.split("=", 1)[1].strip().rstrip(";"))["scenarios"]


def scenario_total(s):
    return round(
        s["fixed_usd"]
        + s["ops_usd_hr"] * s["downtime_min"] / 60
        + s["pax_hr"] * s["pax_usd"]
        + s["partner_seats"] * (s["partner_fare"] + s["partner_handling"]
                                + s["partner_care"])
        + s["delta_capacity"] * (s["delta_handling"] + s["delta_care"]))


def breakeven():
    rows = []
    for s in load_scenarios():
        total = scenario_total(s)
        rows.append({"scenario": s["scenario"], "total_usd": total,
                    "backup_usd_yr": round(s["backup_usd_yr"]),
                    "events_per_year_to_break_even":
                        round(s["backup_usd_yr"] / total, 1)})
    return rows


if __name__ == "__main__":
    for row in breakeven():
        print(row)
