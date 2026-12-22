-- CROWDSTRIKE / DL: top 10 diversion days in the window.
-- Added 2026-12-22.
SELECT event_day, scheduled, cancelled, diverted, late,
  RANK() OVER (ORDER BY diverted DESC) AS diverted_rank
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY diverted DESC
LIMIT 10;
