-- CROWDSTRIKE / AA: top 5 diversion days in the window.
-- Added 2026-12-24.
SELECT event_day, scheduled, cancelled, diverted, late,
  RANK() OVER (ORDER BY diverted DESC) AS diverted_rank
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY diverted DESC
LIMIT 5;
