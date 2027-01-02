-- CROWDSTRIKE / AA: window days with excess cancellations above 2000.
-- Added 2027-01-01.
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 2000
ORDER BY event_day;
