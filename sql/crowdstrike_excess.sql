-- Added 2026-12-19.
-- CROWDSTRIKE: excess cancellations by carrier vs control rate.
SELECT carrier, SUM(cancelled) AS cancelled,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE'
GROUP BY carrier
ORDER BY excess_canc DESC;
