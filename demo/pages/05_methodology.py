"""Methodology: control days, sources, and what this study cannot say."""

import streamlit as st

TITLE = "Methodology & Sources"


def render(ctx):
    st.title("Methodology & Sources")
    st.subheader("Control-day matching")
    st.write(
        "Each event day is matched to the same weekday one and two "
        "weeks either side, excluding other study days (and, for "
        "Newark, the May 9 failure week and the instability after it). "
        "Excess cancellations = actual cancellations minus the "
        "control-day cancellation rate applied to the event-day "
        "schedule. The matching SQL is the HISTORICAL_DAILY secure view "
        "in airline_outages_load_and_analysis.sql."
    )
    st.subheader("Events and sources")
    rows = [{
        "event": o["event_id"],
        "date": o["event_date"],
        "scope": o["scope"],
        "documented_interval": o["documented_interval"],
        "operational_recovery": o["operational_recovery"],
        "cause": o["cause"],
        "source": o["source"],
    } for o in ctx["outages"]]
    st.dataframe(rows)
    st.subheader("Limits")
    st.write(
        "BTS reporting-carrier data lags reality (September 2026 was "
        "the latest release when this study was built), so the "
        "November 2026 incident has timeline evidence only, and the "
        "December 3 case is modeled with synthetic amounts. Control "
        "days remove weekday and schedule effects; they do not remove "
        "weather that happened to land on an event day. Cancellation "
        "counts also reward pre-emptive schedule cuts - a carrier that "
        "cancels early and recovers fast can look worse on day one and "
        "better by day four, which is why the Recovery Curve page "
        "exists."
    )
