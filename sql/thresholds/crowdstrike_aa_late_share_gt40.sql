-- CROWDSTRIKE / AA: window days with late share above 40%.
-- Added 2026-12-21.
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 40
ORDER BY event_day;
