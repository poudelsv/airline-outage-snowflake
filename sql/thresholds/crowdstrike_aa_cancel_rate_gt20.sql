-- CROWDSTRIKE / AA: window days with cancel rate above 20%.
-- Added 2026-12-29.
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 20
ORDER BY event_day;
