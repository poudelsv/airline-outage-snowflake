"""Meaningful daily work (GitHub API version) for airline-outage-snowflake.

Started Dec 14, 2026, after vendor-damage-cost-forecasting and
techops-aog-risk-command-center were completed. Each run does what a
data analyst actually does: 10-18 small, coherent commits a day,
varying in number — a new Snowflake analysis query, a small Python
analysis module, a findings note with numbers computed from the real
study data (study-data.js), a data-quality check, or a docs update —
plus at most one demo build step from scripts/milestone_steps.py.
Commit messages read like a person's work, not a bot's. No skip days:
every day pushes commits (user direction Dec 10).

Mechanics: commits go through the Git Data API via
~/workspace/custom-connectors/custom.github/bin/github.py; no
`git push` from this VM. Idempotent per day via a LOCAL log
(.meaningful_run_log.json) that is never committed to the repo.

Data honesty: history figures are the study's BTS-derived aggregates
already in study-data.js; the December 3 case is a modeled scenario
with synthetic amounts and is labelled as such wherever it appears.
Nothing here invents flight records.

Dry run (no files, no API calls): python3 scripts/meaningful_daily.py --dry-run
"""
import json
import random
import sys
from collections import defaultdict
from datetime import date
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
LOG = ROOT / ".meaningful_run_log.json"
MILESTONE_STATE = ROOT / ".milestone_state.json"
sys.path.insert(0, str(Path.home() / "workspace/custom-connectors/custom.github/bin"))
import github as gh  # noqa: E402
try:
    from milestone_steps import MILESTONE_STEPS
except ImportError:
    MILESTONE_STEPS = []

OWNER = "poudelsv"
REPO = "airline-outage-snowflake"
BRANCH = "main"
EVENTS = ["NOTAM", "CROWDSTRIKE", "NEWARK"]
EVENT_LABELS = {"NOTAM": "FAA NOTAM outage (Jan 2023)",
                "CROWDSTRIKE": "CrowdStrike outage (Jul 2024)",
                "NEWARK": "Newark radar/radio failure (Apr-May 2025)"}
CARRIERS = ["AA", "DL"]


def load_study():
    text = (ROOT / "study-data.js").read_text()
    return json.loads(text.split("=", 1)[1].strip().rstrip(";"))


def load_stats():
    study = load_study()
    hist = study["history"]
    by_event = defaultdict(lambda: {"sched": 0, "canc": 0, "c_sched": 0,
                                    "c_canc": 0, "late": 0, "measured": 0})
    by_event_carrier = defaultdict(lambda: {"sched": 0, "canc": 0,
                                            "c_sched": 0, "c_canc": 0})
    for r in hist:
        e = by_event[r["event"]]
        e["sched"] += r["actual"][0]
        e["canc"] += r["actual"][1]
        e["measured"] += r["actual"][3]
        e["late"] += r["actual"][4]
        e["c_sched"] += r["control"][0]
        e["c_canc"] += r["control"][1]
        ec = by_event_carrier[(r["event"], r["carrier"])]
        ec["sched"] += r["actual"][0]
        ec["canc"] += r["actual"][1]
        ec["c_sched"] += r["control"][0]
        ec["c_canc"] += r["control"][1]

    def excess(d):
        return round(d["canc"] - d["c_canc"] / max(1, d["c_sched"]) * d["sched"])

    events = {}
    for ev, d in by_event.items():
        events[ev] = {**d, "excess": excess(d),
                      "rate": round(100 * d["canc"] / d["sched"], 1),
                      "control_rate": round(100 * d["c_canc"] / max(1, d["c_sched"]), 1)}
    carriers = {f"{ev}/{c}": {**d, "excess": excess(d)}
                for (ev, c), d in by_event_carrier.items()}
    worst_event = max(events, key=lambda ev: events[ev]["excess"])
    scenarios = {s["scenario"]: s for s in study["scenarios"]}
    base = scenarios["Base"]
    base_total = round(base["fixed_usd"] + base["ops_usd_hr"] * base["downtime_min"] / 60
                       + base["pax_hr"] * base["pax_usd"]
                       + base["partner_seats"] * (base["partner_fare"]
                                                  + base["partner_handling"]
                                                  + base["partner_care"])
                       + base["delta_capacity"] * (base["delta_handling"]
                                                   + base["delta_care"]))
    return {"events": events, "carriers": carriers, "worst_event": worst_event,
            "total_canc": sum(d["canc"] for d in by_event.values()),
            "base_total": base_total, "backup_yr": round(base["backup_usd_yr"])}


# ---- change templates: each returns (rel_path, content, message[, key]) ----
def t_excess_sql(rng, S, today):
    body = f"""-- Excess cancellations by event and carrier vs same-weekday controls.
-- Added {today}: the headline damage number, as a standalone query over
-- the HISTORICAL_DAILY view so it can be re-run when BTS refreshes.
SELECT event_id, carrier,
  SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct,
  ROUND(100.0 * SUM(control_cancelled) / SUM(control_scheduled), 1)
    AS control_cancel_rate_pct,
  ROUND(SUM(cancelled)
        - SUM(control_cancelled) / SUM(control_scheduled) * SUM(scheduled))
    AS excess_cancellations
FROM HISTORICAL_DAILY
GROUP BY event_id, carrier
ORDER BY excess_cancellations DESC;
"""
    return ("sql/excess_cancellations_by_event.sql", body,
            "Add excess cancellations query by event and carrier")


def t_recovery_sql(rng, S, today):
    ev = rng.choice(EVENTS)
    body = f"""-- Recovery curve for {ev}: daily cancel rate, actual vs control.
-- Added {today}: day one is the shock; this shows how many days the
-- operation stayed above its control rate afterwards.
SELECT event_day, carrier,
  ROUND(100.0 * cancelled / scheduled, 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled / control_scheduled, 1)
    AS control_cancel_rate_pct,
  ROUND(100.0 * cancelled / scheduled
        - 100.0 * control_cancelled / control_scheduled, 1) AS gap_pp
FROM HISTORICAL_DAILY
WHERE event_id = '{ev}'
ORDER BY event_day, carrier;
"""
    return (f"sql/recovery_curve_{ev.lower()}.sql", body,
            f"Add {ev.lower()} recovery curve query (actual vs control rate)",
            f"recovery-sql::{ev}")


def t_late_sql(rng, S, today):
    body = f"""-- Late arrivals (15+ min) on event days vs control days.
-- Added {today}: cancellations get the headlines, but the flights that
-- did operate ran late for days - this sizes that second-order damage.
SELECT event_id, carrier,
  SUM(measured) AS measured_arrivals,
  SUM(late) AS late_15min_plus,
  ROUND(100.0 * SUM(late) / SUM(measured), 1) AS late_share_pct
FROM HISTORICAL_DAILY
GROUP BY event_id, carrier
ORDER BY late_share_pct DESC;
"""
    return ("sql/late_arrivals_by_event.sql", body,
            "Add late-arrival share query by event and carrier")


def t_diversion_sql(rng, S, today):
    body = f"""-- Diversions on event days: small counts, expensive outcomes.
-- Added {today}: a diverted flight strands an aircraft and crew out of
-- position, so even single-digit counts matter for recovery planning.
SELECT event_id, event_day, carrier, scheduled, cancelled, diverted
FROM HISTORICAL_DAILY
WHERE diverted > 0
ORDER BY diverted DESC, event_day;
"""
    return ("sql/diversions_event_days.sql", body,
            "Add diversions query for event days")


def t_excess_py(rng, S, today):
    body = f'''"""Excess cancellations vs same-weekday controls, from study-data.js.

Added {today}: the same math as sql/excess_cancellations_by_event.sql,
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
    agg = defaultdict(lambda: {{"sched": 0, "canc": 0, "c_sched": 0, "c_canc": 0}})
    for r in load_history():
        d = agg[(r["event"], r["carrier"])]
        d["sched"] += r["actual"][0]
        d["canc"] += r["actual"][1]
        d["c_sched"] += r["control"][0]
        d["c_canc"] += r["control"][1]
    out = []
    for (event, carrier), d in sorted(agg.items()):
        expected = d["c_canc"] / max(1, d["c_sched"]) * d["sched"]
        out.append({{"event": event, "carrier": carrier,
                    "scheduled": d["sched"], "cancelled": d["canc"],
                    "cancel_rate_pct": round(100 * d["canc"] / d["sched"], 1),
                    "excess_cancellations": round(d["canc"] - expected)}})
    return sorted(out, key=lambda r: -r["excess_cancellations"])


if __name__ == "__main__":
    for row in excess_by_event_carrier():
        print(row)
'''
    return ("src/analysis/excess_cancellations.py", body,
            "Add excess cancellations analysis module")


def t_recovery_py(rng, S, today):
    body = f'''"""Recovery curve: days until the cancel rate returns to control level.

Added {today}: for each event and carrier, the first day the actual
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
    for event in sorted({{r["event"] for r in hist}}):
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
            out.append({{"event": event, "carrier": carrier,
                        "days_to_recover": lag,
                        "window_days": len(rows)}})
    return out


if __name__ == "__main__":
    for row in recovery_lag():
        print(row)
'''
    return ("src/analysis/recovery_curve.py", body,
            "Add recovery lag analysis module")


def t_cost_model_py(rng, S, today):
    body = f'''"""December 3 scenario cost model (Low / Base / High).

Added {today}: every input is a documented assumption in study-data.js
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
        rows.append({{"scenario": s["scenario"], "total_usd": total,
                    "backup_usd_yr": round(s["backup_usd_yr"]),
                    "events_per_year_to_break_even":
                        round(s["backup_usd_yr"] / total, 1)}})
    return rows


if __name__ == "__main__":
    for row in breakeven():
        print(row)
'''
    return ("src/analysis/cost_model.py", body,
            "Add Dec 3 scenario cost model module with break-even math")


def t_data_quality(rng, S, today):
    body = f'''"""Data quality checks for study-data.js.

Added {today}: run before regenerating the demo so a bad edit to the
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
        label = f"{{r['event']}} {{r['day']}} {{r['carrier']}}"
        for name in ("actual", "control"):
            arr = r[name]
            if len(arr) != 5:
                issues.append(f"{{label}} {{name}} has {{len(arr)}} fields, want 5")
                continue
            sched, canc, div, measured, late = arr
            if min(arr) < 0:
                issues.append(f"{{label}} {{name}} has a negative count")
            if canc > sched:
                issues.append(f"{{label}} {{name}} cancelled > scheduled")
            if measured > sched:
                issues.append(f"{{label}} {{name}} measured > scheduled")
            if late > measured:
                issues.append(f"{{label}} {{name}} late > measured")
        if r["control_days"] < 1:
            issues.append(f"{{label}} has no control days")
    for s in study["scenarios"]:
        for k, v in s.items():
            if k != "scenario" and v <= 0:
                issues.append(f"scenario {{s['scenario']}} {{k}} is not positive")
    return issues


if __name__ == "__main__":
    found = run_checks()
    print(f"{{len(found)}} data quality issues" if found
          else "all data quality checks passed")
    for i in found:
        print(" -", i)
'''
    return ("src/data_quality.py", body,
            "Add data quality checks for the study data")


def t_findings_note(rng, S, today):
    topic = rng.choice(["worst_event", "carrier_gap", "breakeven"])
    if topic == "worst_event":
        ev = S["worst_event"]
        d = S["events"][ev]
        title = f"{EVENT_LABELS[ev]} did the most damage"
        text = (f"Across the {ev} window, AA and DL together cancelled "
                f"{d['canc']:,} of {d['sched']:,} scheduled flights "
                f"({d['rate']}% vs a {d['control_rate']}% control rate) - "
                f"{d['excess']:,} excess cancellations, the largest of the "
                f"three events studied. The control-day match is what makes "
                f"that number defensible: it strips out weekday and "
                f"schedule-size effects before blaming the outage.")
        fname = f"analysis/notes/{today}-worst-event.md"
        msg = f"Add findings note: {ev.lower()} did the most damage"
    elif topic == "carrier_gap":
        cs = S["carriers"]["CROWDSTRIKE/DL"]
        ca = S["carriers"]["CROWDSTRIKE/AA"]
        title = "CrowdStrike hit Delta harder than American"
        text = (f"In the CrowdStrike window Delta cancelled {cs['canc']:,} "
                f"flights ({cs['excess']:,} excess vs control) against "
                f"American's {ca['canc']:,} ({ca['excess']:,} excess). Same "
                f"faulty update, very different blast radius - the "
                f"difference is recovery architecture, not exposure. The "
                f"recovery curve (src/analysis/recovery_curve.py) shows how "
                f"long each carrier stayed above its control rate.")
        fname = f"analysis/notes/{today}-carrier-gap.md"
        msg = "Add findings note: CrowdStrike hit Delta harder than American"
    else:
        title = "What a backup system has to prevent"
        text = (f"The modeled December 3 base case totals "
                f"${S['base_total']:,} against a ${S['backup_yr']:,}/year "
                f"backup system - about "
                f"{S['backup_yr'] / S['base_total']:.1f} base-case events a "
                f"year to break even. That is a scenario with synthetic "
                f"amounts, not a measured loss, but it frames the "
                f"investment question correctly: resilience spending is "
                f"insurance, and this is the premium-to-payout ratio.")
        fname = f"analysis/notes/{today}-breakeven.md"
        msg = "Add findings note: what a backup system has to prevent"
    body = (f"# {title}\n\nDate: {today}\n\n{text}\n\n"
            f"Source: study-data.js (BTS-derived aggregates vs same-weekday "
            f"controls; December 3 figures are a modeled scenario).\n")
    return (fname, body, msg, f"findings::{topic}::{today}")


def t_methodology_doc(rng, S, today):
    body = f"""# Control-day matching: how the comparison is built

Date: {today}

Each event day is matched to the same weekday one and two weeks either
side (+/- 7 and +/- 14 days), excluding other study days and, for
Newark, the May 9 failure week and the instability after it. The
HISTORICAL_DAILY secure view in airline_outages_load_and_analysis.sql
does the matching in Snowflake; study-data.js carries the aggregated
result the demo reads.

Excess cancellations = actual cancellations - (control cancellation
rate x event-day schedule). Using a rate rather than raw control counts
matters: schedules differ by weekday and season, and a carrier that
pre-cancels shrinks its own denominator.

Limits: control days remove weekday and schedule effects, not weather
that landed on an event day. BTS data lags (September 2026 was the
latest release when the study was built), so November 2026 has timeline
evidence only and December 3 is a modeled scenario.
"""
    return ("docs/control_day_methodology.md", body,
            "Document the control-day matching methodology")


def t_data_dictionary(rng, S, today):
    body = f"""# Data dictionary

Date: {today}

## study-data.js

- `history[]` — one row per event day and carrier. `actual` and
  `control` are `[scheduled, cancelled, diverted, measured, late]`
  counts (measured = arrivals with a recorded delay flag, late =
  arrivals 15+ minutes late). `control_days` is how many same-weekday
  control days the control counts aggregate.
- `scenarios[]` — Low/Base/High inputs for the modeled December 3
  case: downtime, fixed and hourly ops cost, passenger hours and
  value, reaccommodation seats/fares/handling/care for partner and
  Delta capacity, and the backup-system annual cost. Synthetic
  amounts and seat assumptions.
- `outages[]` — event timeline evidence: scope, documented interval,
  operational recovery, cause, and source URL per event.

## Snowflake tables (airline_outages_load_and_analysis.sql)

- `BTS_FLIGHTS` — curated BTS reporting-carrier extract (flight_date,
  carrier, origin, dest, cancelled, diverted, arr_del_15, source
  archive and row for lineage).
- `OUTAGES`, `SCENARIOS` — the same timeline and scenario inputs as
  study-data.js, loaded for SQL analysis.
- `HISTORICAL_DAILY` — secure view matching event days to control days.
"""
    return ("docs/data_dictionary.md", body,
            "Add data dictionary for the study data and Snowflake tables")


def t_event_sql(rng, S, today):
    ev = rng.choice(EVENTS)
    angle = rng.choice(["daily_detail", "carrier_totals", "late_share"])
    label = {"daily_detail": "daily detail", "carrier_totals": "carrier totals",
             "late_share": "late arrival share"}[angle]
    if angle == "daily_detail":
        sql = f"""-- {ev}: day-by-day actual vs control.
SELECT event_day, carrier, scheduled, cancelled, diverted,
  control_scheduled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = '{ev}'
ORDER BY event_day, carrier;"""
    elif angle == "carrier_totals":
        sql = f"""-- {ev}: window totals by carrier.
SELECT carrier, SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = '{ev}'
GROUP BY carrier
ORDER BY cancel_rate_pct DESC;"""
    else:
        sql = f"""-- {ev}: late arrival share by carrier.
SELECT carrier, SUM(measured) AS measured_arrivals,
  SUM(late) AS late_15min_plus,
  ROUND(100.0 * SUM(late) / SUM(measured), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = '{ev}'
GROUP BY carrier
ORDER BY late_share_pct DESC;"""
    body = f"-- Added {today}.\n{sql}\n"
    return (f"sql/{ev.lower()}_{angle}.sql", body,
            f"Add {ev.lower()} {label} query",
            f"event-sql::{ev}::{angle}")


def t_sensitivity_py(rng, S, today):
    body = f'''"""Scenario sensitivity: which Dec 3 assumption moves the total most.

Added {today}: one-at-a-time +/-25% swings on the Base scenario inputs.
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
            rows.append({{"input": key,
                        "swing_pct": round((direction - 1) * 100),
                        "total_usd": round(_total(varied)),
                        "change_usd": round(_total(varied) - base_total)}})
    return sorted(rows, key=lambda r: -abs(r["change_usd"]))


if __name__ == "__main__":
    for row in sensitivity():
        print(row)
'''
    return ("src/analysis/scenario_sensitivity.py", body,
            "Add scenario sensitivity analysis for the Dec 3 cost model")


TEMPLATES = [t_excess_sql, t_recovery_sql, t_late_sql, t_diversion_sql,
             t_excess_py, t_recovery_py, t_cost_model_py, t_data_quality,
             t_findings_note, t_methodology_doc, t_data_dictionary,
             t_event_sql, t_sensitivity_py]

# One-time bootstrap: the automation itself lands in the repo on the
# first publishing day, like the other projects.
BOOTSTRAP = [
    ("scripts/meaningful_daily.py",
     "Add daily publishing automation (meaningful commits via GitHub API)"),
    ("scripts/milestone_steps.py",
     "Add demo milestone queue for the daily build sessions"),
]


def main():
    dry_run = "--dry-run" in sys.argv
    today = date.today().isoformat()
    log = {}
    if LOG.exists():
        try:
            log = json.loads(LOG.read_text())
        except json.JSONDecodeError:
            log = {}
    if log.get("last_run_date") == today:
        print(f"already ran today ({today}); nothing to do")
        return 0
    rng = random.Random(today)  # same picks if re-run on the same day
    # No skip days (user direction Dec 10): every day pushes commits.
    n = rng.randint(10, 18)
    S = load_stats()
    used = set(log.get("used_paths", []))
    mstate = {}
    if MILESTONE_STATE.exists():
        try:
            mstate = json.loads(MILESTONE_STATE.read_text())
        except json.JSONDecodeError:
            mstate = {}
    done_steps = set(mstate.get("done", []))
    picks = []
    for rel, msg in BOOTSTRAP:
        key = f"bootstrap::{rel}"
        if key not in used:
            picks.append((rel, (ROOT / rel).read_text(), msg, key))
    for step in MILESTONE_STEPS:
        if step["id"] in done_steps:
            continue
        picks.append((step["rel"], step["content"], step["message"], step["id"]))
        done_steps.add(step["id"])
        break
    attempts = 0
    order = TEMPLATES[:]
    rng.shuffle(order)
    while len(picks) < n and attempts < 80:
        attempts += 1
        fn = order[attempts % len(order)]
        try:
            result = fn(rng, S, today)
        except Exception:
            continue
        rel, content, msg = result[0], result[1], result[2]
        key = result[3] if len(result) > 3 else rel
        if key in used or any(p[3] == key for p in picks):
            continue
        picks.append((rel, content, msg, key))
    if dry_run:
        print(f"dry-run: would create {len(picks)} meaningful commits for {today}:")
        for rel, _, msg, _ in picks:
            print(f"  - {msg} [{rel}]")
        return 0
    status, repo = gh.get_repo(OWNER, REPO)
    if status != 200:
        print(f"ERROR: repo {OWNER}/{REPO} not accessible ({status}); refusing to run.",
              file=sys.stderr)
        return 1
    done = []
    for rel, content, msg, _key in picks:
        local = ROOT / rel
        local.parent.mkdir(parents=True, exist_ok=True)
        local.write_text(content)
        sha, _ = gh.commit_files(OWNER, REPO, BRANCH, msg, [(rel, str(local))])
        done.append({"path": rel, "message": msg, "sha": sha[:7]})
        print(f"commit {sha[:7]}: {msg}")
    LOG.write_text(json.dumps({"last_run_date": today, "skipped": False,
                               "commits": done,
                               "used_paths": sorted(used | {p[3] for p in picks})},
                              indent=2))
    MILESTONE_STATE.write_text(json.dumps({"done": sorted(done_steps)}, indent=2))
    print(f"done: {len(done)} meaningful commits via API ({today})")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
