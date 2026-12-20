-- CROWDSTRIKE / AA deep dive: late arrivals vs cancellations.
-- Added 2026-12-19.
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct,
  cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;
