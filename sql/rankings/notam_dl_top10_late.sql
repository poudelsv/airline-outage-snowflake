-- NOTAM / DL: top 10 late arrival days in the window.
-- Added 2026-12-23.
SELECT event_day, scheduled, cancelled, diverted, late,
  RANK() OVER (ORDER BY late DESC) AS late_rank
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY late DESC
LIMIT 10;
