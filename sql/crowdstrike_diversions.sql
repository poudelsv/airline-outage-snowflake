-- Added 2026-12-19.
-- CROWDSTRIKE: diversions by carrier.
SELECT carrier, SUM(scheduled) AS scheduled, SUM(diverted) AS diverted,
  ROUND(100.0 * SUM(diverted) / SUM(scheduled), 2) AS diversion_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE'
GROUP BY carrier
ORDER BY diversion_rate_pct DESC;
