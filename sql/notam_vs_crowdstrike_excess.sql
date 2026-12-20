-- Added 2026-12-19.
-- NOTAM vs CROWDSTRIKE: excess cancellations by carrier.
SELECT event_id, carrier, SUM(cancelled) AS cancelled,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id IN ('NOTAM', 'CROWDSTRIKE')
GROUP BY event_id, carrier
ORDER BY excess_canc DESC;
