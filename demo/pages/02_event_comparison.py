"""Event comparison: AA vs DL, day by day, actual vs control."""

import streamlit as st

TITLE = "Event Comparison"


def render(ctx):
    history = ctx["history"]
    st.title("Event Comparison: American vs Delta")
    st.write(
        "Each event day is matched to same-weekday control days. The "
        "gap between the actual cancellation rate and the control rate "
        "is the outage signal; the schedule size is the denominator, so "
        "a carrier that pre-cancels shows up here, not hidden."
    )
    events = sorted({r["event"] for r in history})
    event = st.selectbox("Event", events)
    rows = []
    for r in history:
        if r["event"] != event:
            continue
        sched, canc = r["actual"][0], r["actual"][1]
        c_sched, c_canc = r["control"][0], r["control"][1]
        rows.append({
            "day": r["day"],
            "carrier": r["carrier"],
            "scheduled": sched,
            "cancelled": canc,
            "cancel_rate_pct": round(100 * canc / sched, 1),
            "control_cancel_rate_pct": round(100 * c_canc / max(1, c_sched), 1),
            "excess_cancellations": round(canc - c_canc / max(1, c_sched) * sched),
            "late_arrivals_15min_plus": r["actual"][4],
            "measured_arrivals": r["actual"][3],
        })
    rows.sort(key=lambda r: (r["day"], r["carrier"]))
    st.dataframe(rows)
    st.subheader("Excess cancellations by carrier")
    by_carrier = {}
    for r in rows:
        by_carrier[r["carrier"]] = by_carrier.get(r["carrier"], 0) + r["excess_cancellations"]
    st.bar_chart(by_carrier)
    for carrier, excess in sorted(by_carrier.items()):
        st.write(f"{carrier}: {excess:,} excess cancellations across the "
                 f"{event} window.")
