-- Recovery curve for CROWDSTRIKE: daily cancel rate, actual vs control.
-- Added 2026-12-15: day one is the shock; this shows how many days the
-- operation stayed above its control rate afterwards.
SELECT event_day, carrier,
  ROUND(100.0 * cancelled / scheduled, 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled / control_scheduled, 1)
    AS control_cancel_rate_pct,
  ROUND(100.0 * cancelled / scheduled
        - 100.0 * control_cancelled / control_scheduled, 1) AS gap_pp
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE'
ORDER BY event_day, carrier;
