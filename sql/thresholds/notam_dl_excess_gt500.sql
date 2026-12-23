-- NOTAM / DL: window days with excess cancellations above 500.
-- Added 2026-12-23.
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 500
ORDER BY event_day;
