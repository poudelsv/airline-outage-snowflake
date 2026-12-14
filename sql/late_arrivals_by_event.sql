-- Late arrivals (15+ min) on event days vs control days.
-- Added 2026-12-14: cancellations get the headlines, but the flights that
-- did operate ran late for days - this sizes that second-order damage.
SELECT event_id, carrier,
  SUM(measured) AS measured_arrivals,
  SUM(late) AS late_15min_plus,
  ROUND(100.0 * SUM(late) / SUM(measured), 1) AS late_share_pct
FROM HISTORICAL_DAILY
GROUP BY event_id, carrier
ORDER BY late_share_pct DESC;
