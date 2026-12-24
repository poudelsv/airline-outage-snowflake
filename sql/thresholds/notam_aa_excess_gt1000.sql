-- NOTAM / AA: window days with excess cancellations above 1000.
-- Added 2026-12-24.
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 1000
ORDER BY event_day;
