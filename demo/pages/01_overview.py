"""Overview: the three historical events and the headline damage."""

import streamlit as st

TITLE = "Overview"

# actual/control arrays: [scheduled, cancelled, diverted, measured, late]
EVENT_LABELS = {
    "NOTAM": "FAA NOTAM outage (Jan 2023)",
    "CROWDSTRIKE": "CrowdStrike outage (Jul 2024)",
    "NEWARK": "Newark radar/radio failure (Apr-May 2025)",
}


def _event_totals(history):
    totals = {}
    for row in history:
        t = totals.setdefault(row["event"], {"scheduled": 0, "cancelled": 0,
                                            "control_scheduled": 0,
                                            "control_cancelled": 0})
        t["scheduled"] += row["actual"][0]
        t["cancelled"] += row["actual"][1]
        t["control_scheduled"] += row["control"][0]
        t["control_cancelled"] += row["control"][1]
    return totals


def render(ctx):
    history = ctx["history"]
    st.title("The Cost of Airline Outages")
    st.write(
        "American Airlines vs Delta Air Lines across three system "
        "outages, measured from BTS reporting-carrier records against "
        "same-weekday control days (+/- 1 or 2 weeks). Excess "
        "cancellations are the event-day cancellations above what the "
        "control-day rate predicts for the same schedule."
    )
    totals = _event_totals(history)
    rows = []
    for event, t in totals.items():
        control_rate = t["control_cancelled"] / max(1, t["control_scheduled"])
        expected = control_rate * t["scheduled"]
        rows.append({
            "event": EVENT_LABELS.get(event, event),
            "scheduled": t["scheduled"],
            "cancelled": t["cancelled"],
            "cancel_rate_pct": round(100 * t["cancelled"] / t["scheduled"], 1),
            "control_cancel_rate_pct": round(100 * control_rate, 1),
            "excess_cancellations": round(t["cancelled"] - expected),
        })
    worst = max(rows, key=lambda r: r["excess_cancellations"])
    col1, col2, col3 = st.columns(3)
    col1.metric("Events studied", f"{len(rows)}")
    col2.metric("Total cancellations (event windows)",
                f"{sum(r['cancelled'] for r in rows):,}")
    col3.metric("Largest excess", f"{worst['event']}: "
                f"{worst['excess_cancellations']:,} excess cancellations")
    st.subheader("Damage by event (both carriers)")
    st.bar_chart({r["event"]: r["excess_cancellations"] for r in rows})
    st.dataframe(rows)
