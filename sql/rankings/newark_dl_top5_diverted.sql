-- NEWARK / DL: top 5 diversion days in the window.
-- Added 2026-12-21.
SELECT event_day, scheduled, cancelled, diverted, late,
  RANK() OVER (ORDER BY diverted DESC) AS diverted_rank
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY diverted DESC
LIMIT 5;
