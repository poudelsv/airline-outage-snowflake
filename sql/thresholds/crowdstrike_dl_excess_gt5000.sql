-- CROWDSTRIKE / DL: window days with excess cancellations above 5000.
-- Added 2026-12-25.
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 5000
ORDER BY event_day;
