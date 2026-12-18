-- AA summary view: window totals by event.
-- Added 2026-12-18.
CREATE OR REPLACE VIEW AA_EVENT_SUMMARY AS
SELECT event_id,
  SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled,
  SUM(diverted) AS diverted,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct,
  ROUND(100.0 * SUM(control_cancelled)
        / SUM(control_scheduled), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE carrier = 'AA'
GROUP BY event_id;
