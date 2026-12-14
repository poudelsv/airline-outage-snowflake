-- Excess cancellations by event and carrier vs same-weekday controls.
-- Added 2026-12-14: the headline damage number, as a standalone query over
-- the HISTORICAL_DAILY view so it can be re-run when BTS refreshes.
SELECT event_id, carrier,
  SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct,
  ROUND(100.0 * SUM(control_cancelled) / SUM(control_scheduled), 1)
    AS control_cancel_rate_pct,
  ROUND(SUM(cancelled)
        - SUM(control_cancelled) / SUM(control_scheduled) * SUM(scheduled))
    AS excess_cancellations
FROM HISTORICAL_DAILY
GROUP BY event_id, carrier
ORDER BY excess_cancellations DESC;
