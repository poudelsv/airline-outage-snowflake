-- NEWARK / AA: window days with cancel rate above 25%.
-- Added 2026-12-22.
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 25
ORDER BY event_day;
