-- NEWARK / AA: top 10 cancellation days in the window.
-- Added 2026-12-21.
SELECT event_day, scheduled, cancelled, diverted, late,
  RANK() OVER (ORDER BY cancelled DESC) AS cancelled_rank
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY cancelled DESC
LIMIT 10;
