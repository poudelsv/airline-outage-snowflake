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
-- NEWARK / DL — daily excess cancellations (added 2026-12-18)
-- NEWARK / DL: excess cancellations by day vs control rate.
SELECT event_day, scheduled, cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY event_day;
