-- CROWDSTRIKE / DL deep dive: window totals vs control.
-- Added 2026-12-18.
SELECT 'actual' AS side, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
UNION ALL
SELECT 'control', SUM(control_scheduled), SUM(control_cancelled),
  NULL, NULL
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL';
