-- NOTAM / AA: window days with cancel rate above 25%.
-- Added 2026-12-24.
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 25
ORDER BY event_day;
