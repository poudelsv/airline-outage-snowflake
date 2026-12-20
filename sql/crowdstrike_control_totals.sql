-- Added 2026-12-19.
-- CROWDSTRIKE: control baseline totals by carrier.
SELECT carrier, SUM(control_scheduled) AS control_scheduled,
  SUM(control_cancelled) AS control_cancelled,
  ROUND(100.0 * SUM(control_cancelled)
        / SUM(control_scheduled), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE'
GROUP BY carrier
ORDER BY control_rate_pct DESC;
