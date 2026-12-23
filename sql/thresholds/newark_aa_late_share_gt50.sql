-- NEWARK / AA: window days with late share above 50%.
-- Added 2026-12-23.
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 50
ORDER BY event_day;
