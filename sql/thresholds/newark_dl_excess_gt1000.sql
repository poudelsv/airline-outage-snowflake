-- NEWARK / DL: window days with excess cancellations above 1000.
-- Added 2026-12-31.
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 1000
ORDER BY event_day;
