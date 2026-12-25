-- NEWARK / AA: window days with cancel rate above 10%.
-- Added 2026-12-25.
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 10
ORDER BY event_day;
