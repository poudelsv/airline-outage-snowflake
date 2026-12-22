-- NEWARK / AA: top 10 late arrival days in the window.
-- Added 2026-12-22.
SELECT event_day, scheduled, cancelled, diverted, late,
  RANK() OVER (ORDER BY late DESC) AS late_rank
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY late DESC
LIMIT 10;
