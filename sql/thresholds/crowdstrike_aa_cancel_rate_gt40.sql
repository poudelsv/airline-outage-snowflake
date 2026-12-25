-- CROWDSTRIKE / AA: window days with cancel rate above 40%.
-- Added 2026-12-25.
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 40
ORDER BY event_day;
