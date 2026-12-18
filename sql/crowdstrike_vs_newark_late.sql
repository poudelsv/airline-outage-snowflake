-- Added 2026-12-18.
-- CROWDSTRIKE vs NEWARK: late arrival share by carrier.
SELECT event_id, carrier, SUM(measured) AS measured_arrivals,
  SUM(late) AS late_15min_plus,
  ROUND(100.0 * SUM(late) / SUM(measured), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id IN ('CROWDSTRIKE', 'NEWARK')
GROUP BY event_id, carrier
ORDER BY late_share_pct DESC;
