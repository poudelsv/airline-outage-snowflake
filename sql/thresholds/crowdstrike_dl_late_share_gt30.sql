-- CROWDSTRIKE / DL: window days with late share above 30%.
-- Added 2026-12-23.
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 30
ORDER BY event_day;
