-- CROWDSTRIKE / DL: window days with cancel rate above 20%.
-- Added 2026-12-24.
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 20
ORDER BY event_day;
