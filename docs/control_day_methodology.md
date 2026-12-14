# Control-day matching: how the comparison is built

Date: 2026-12-14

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
