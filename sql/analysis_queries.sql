-- Shared analysis queries for the airline outage study.
-- HISTORICAL_DAILY is the secure view from
-- airline_outages_load_and_analysis.sql.
-- CROWDSTRIKE / DL — daily late arrival share (added 2026-12-18)
-- CROWDSTRIKE / DL: late arrival share by day.
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY event_day;
-- CROWDSTRIKE / DL — daily diversions (added 2026-12-18)
-- CROWDSTRIKE / DL: diversions by day.
SELECT event_day, scheduled, diverted,
  ROUND(100.0 * diverted / NULLIF(scheduled, 0), 2) AS diversion_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY event_day;
