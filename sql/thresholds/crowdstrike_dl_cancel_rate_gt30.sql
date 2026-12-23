-- CROWDSTRIKE / DL: window days with cancel rate above 30%.
-- Added 2026-12-23.
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 30
ORDER BY event_day;
