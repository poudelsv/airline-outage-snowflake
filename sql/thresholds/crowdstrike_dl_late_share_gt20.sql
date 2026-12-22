-- CROWDSTRIKE / DL: window days with late share above 20%.
-- Added 2026-12-21.
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 20
ORDER BY event_day;
