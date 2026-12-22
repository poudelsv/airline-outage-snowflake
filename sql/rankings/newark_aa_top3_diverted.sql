-- NEWARK / AA: top 3 diversion days in the window.
-- Added 2026-12-22.
SELECT event_day, scheduled, cancelled, diverted, late,
  RANK() OVER (ORDER BY diverted DESC) AS diverted_rank
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY diverted DESC
LIMIT 3;
