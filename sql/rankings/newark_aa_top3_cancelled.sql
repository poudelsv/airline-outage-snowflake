-- NEWARK / AA: top 3 cancellation days in the window.
-- Added 2026-12-23.
SELECT event_day, scheduled, cancelled, diverted, late,
  RANK() OVER (ORDER BY cancelled DESC) AS cancelled_rank
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY cancelled DESC
LIMIT 3;
