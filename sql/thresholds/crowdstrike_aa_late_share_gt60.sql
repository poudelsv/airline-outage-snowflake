-- CROWDSTRIKE / AA: window days with late share above 60%.
-- Added 2026-12-22.
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 60
ORDER BY event_day;
