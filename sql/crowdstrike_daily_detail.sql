-- Added 2026-12-14.
-- CROWDSTRIKE: day-by-day actual vs control.
SELECT event_day, carrier, scheduled, cancelled, diverted,
  control_scheduled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE'
ORDER BY event_day, carrier;
