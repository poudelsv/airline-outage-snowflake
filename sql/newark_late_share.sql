-- Added 2026-12-18.
-- NEWARK: late arrival share by carrier.
SELECT carrier, SUM(measured) AS measured_arrivals,
  SUM(late) AS late_15min_plus,
  ROUND(100.0 * SUM(late) / SUM(measured), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK'
GROUP BY carrier
ORDER BY late_share_pct DESC;
