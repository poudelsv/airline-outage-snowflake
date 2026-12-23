-- NEWARK / AA: window days with cancel rate above 2%.
-- Added 2026-12-23.
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 2
ORDER BY event_day;
