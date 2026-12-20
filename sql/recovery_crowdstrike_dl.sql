-- CROWDSTRIKE / DL recovery curve: daily rate vs control rate.
-- Added 2026-12-19.
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0)
        - 100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS gap_pp
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY event_day;
