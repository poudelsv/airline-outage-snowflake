# Data dictionary

Date: 2026-12-14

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
