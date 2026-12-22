-- CROWDSTRIKE / DL: window days with late share above 10%.
-- Added 2026-12-22.
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 10
ORDER BY event_day;
