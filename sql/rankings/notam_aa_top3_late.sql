-- NOTAM / AA: top 3 late arrival days in the window.
-- Added 2026-12-26.
SELECT event_day, scheduled, cancelled, diverted, late,
  RANK() OVER (ORDER BY late DESC) AS late_rank
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY late DESC
LIMIT 3;
