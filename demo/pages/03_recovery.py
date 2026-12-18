"""Recovery: how fast each carrier's cancellation rate normalises."""

import streamlit as st

TITLE = "Recovery Curve"


def render(ctx):
    history = ctx["history"]
    st.title("Recovery Curve")
    st.write(
        "Cancellation rate by day through each event window, actual vs "
        "control. The interesting question is not who got hit hardest "
        "on day one - it is whose operation was still cancelling above "
        "the control rate three, four, five days later."
    )
    events = sorted({r["event"] for r in history})
    event = st.selectbox("Event", events)
    days = sorted({r["day"] for r in history if r["event"] == event})
    series = {}
    for carrier in ("AA", "DL"):
        rates = []
        for day in days:
            match = [r for r in history if r["event"] == event
                     and r["day"] == day and r["carrier"] == carrier]
            if match:
                r = match[0]
                rates.append(round(100 * r["actual"][1] / r["actual"][0], 1))
            else:
                rates.append(None)
        series[f"{carrier} cancel rate %"] = rates
    control_rates = []
    for day in days:
        rows = [r for r in history if r["event"] == event and r["day"] == day]
        c_sched = sum(r["control"][0] for r in rows)
        c_canc = sum(r["control"][1] for r in rows)
        control_rates.append(round(100 * c_canc / max(1, c_sched), 1))
    series["Control cancel rate %"] = control_rates
    st.line_chart({**{"day": days}, **series}, x="day")
    st.dataframe([{"day": d, **{k: v[i] for k, v in series.items()}}
                  for i, d in enumerate(days)])
