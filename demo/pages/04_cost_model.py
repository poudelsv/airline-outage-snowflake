"""Cost model: the modeled December 3 Delta case, Low/Base/High."""

import streamlit as st

TITLE = "Cost Model (Dec 3 Case)"


def _scenario_cost(s):
    """Total modeled cost of one scenario, from its documented inputs."""
    downtime_hr = s["downtime_min"] / 60
    fixed = s["fixed_usd"]
    ops = s["ops_usd_hr"] * downtime_hr
    pax_time = s["pax_hr"] * s["pax_usd"]
    partner = s["partner_seats"] * (s["partner_fare"] + s["partner_handling"]
                                    + s["partner_care"])
    delta_care = s["delta_capacity"] * (s["delta_handling"] + s["delta_care"])
    return {
        "scenario": s["scenario"],
        "downtime_min": s["downtime_min"],
        "fixed_usd": round(fixed),
        "ops_usd": round(ops),
        "passenger_time_usd": round(pax_time),
        "partner_reaccommodation_usd": round(partner),
        "delta_care_usd": round(delta_care),
        "total_usd": round(fixed + ops + pax_time + partner + delta_care),
        "backup_system_usd_per_year": round(s["backup_usd_yr"]),
    }


def render(ctx):
    st.title("Cost Model: Modeled December 3 Delta Case")
    st.write(
        "This page is a scenario model, not a measured loss: the "
        "December 3 case uses synthetic amounts and seat assumptions "
        "(Low / Base / High). It exists to size the decision - what a "
        "backup system would have to prevent per year to pay for "
        "itself - not to state what Delta actually spent."
    )
    rows = [_scenario_cost(s) for s in ctx["scenarios"]]
    base = next(r for r in rows if r["scenario"] == "Base")
    col1, col2, col3 = st.columns(3)
    col1.metric("Base-case total", f"${base['total_usd']:,}")
    col2.metric("Backup system (per year)",
                f"${base['backup_system_usd_per_year']:,}")
    col3.metric("Base cases to break even",
                f"{base['backup_system_usd_per_year'] / base['total_usd']:.1f} per year")
    st.subheader("Scenario totals")
    st.bar_chart({r["scenario"]: r["total_usd"] for r in rows})
    st.dataframe(rows)
    st.write(
        "Inputs per scenario (downtime, fixed cost, ops cost per hour, "
        "passenger hours and value, reaccommodation seats and fares) "
        "live in study-data.js and the SCENARIOS table in the Snowflake "
        "SQL, so every number here can be traced to an assumption."
    )
