-- NOTAM / AA: window days with excess cancellations above 0.
-- Added 2026-12-25.
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 0
ORDER BY event_day;
