-- CROWDSTRIKE / DL: top 10 cancellation days in the window.
-- Added 2026-12-27.
SELECT event_day, scheduled, cancelled, diverted, late,
  RANK() OVER (ORDER BY cancelled DESC) AS cancelled_rank
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY cancelled DESC
LIMIT 10;
