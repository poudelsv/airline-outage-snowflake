-- Shared analysis queries for the airline outage study.
-- HISTORICAL_DAILY is the secure view from
-- airline_outages_load_and_analysis.sql.
-- NOTAM / DL — daily diversions (added 2026-12-18)
-- NOTAM / DL: diversions by day.
SELECT event_day, scheduled, diverted,
  ROUND(100.0 * diverted / NULLIF(scheduled, 0), 2) AS diversion_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY event_day;
