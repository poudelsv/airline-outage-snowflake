-- CROWDSTRIKE summary view: window totals by carrier.
-- Added 2026-12-18.
CREATE OR REPLACE VIEW CROWDSTRIKE_SUMMARY AS
SELECT carrier,
  SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled,
  SUM(diverted) AS diverted,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct,
  ROUND(100.0 * SUM(control_cancelled)
        / SUM(control_scheduled), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE'
GROUP BY carrier;
