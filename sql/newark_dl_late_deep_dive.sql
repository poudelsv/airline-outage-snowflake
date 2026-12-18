-- NEWARK / DL deep dive: late arrivals vs cancellations.
-- Added 2026-12-18.
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct,
  cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY event_day;
