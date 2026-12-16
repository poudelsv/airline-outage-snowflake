-- Added 2026-12-16.
-- CROWDSTRIKE: window totals by carrier.
SELECT carrier, SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE'
GROUP BY carrier
ORDER BY cancel_rate_pct DESC;
