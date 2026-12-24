-- NEWARK / DL: window days with late share above 40%.
-- Added 2026-12-24.
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 40
ORDER BY event_day;
