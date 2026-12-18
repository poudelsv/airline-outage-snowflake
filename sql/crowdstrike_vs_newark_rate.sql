-- Added 2026-12-18.
-- CROWDSTRIKE vs NEWARK: cancel rate vs control rate.
SELECT event_id, carrier,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct,
  ROUND(100.0 * SUM(control_cancelled)
        / SUM(control_scheduled), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id IN ('CROWDSTRIKE', 'NEWARK')
GROUP BY event_id, carrier
ORDER BY cancel_rate_pct DESC;
