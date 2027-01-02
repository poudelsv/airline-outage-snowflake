-- NOTAM / AA: window days with late share above 50%.
-- Added 2027-01-01.
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 50
ORDER BY event_day;
