-- CROWDSTRIKE / AA data quality checks on HISTORICAL_DAILY.
-- Added 2026-12-19.
SELECT COUNT(*) AS rows_in_window,
  SUM(CASE WHEN scheduled IS NULL OR scheduled < 0 THEN 1 ELSE 0 END)
    AS bad_scheduled,
  SUM(CASE WHEN cancelled > scheduled THEN 1 ELSE 0 END)
    AS cancelled_over_scheduled,
  SUM(CASE WHEN control_scheduled IS NULL
            OR control_scheduled = 0 THEN 1 ELSE 0 END)
    AS missing_control,
  SUM(CASE WHEN late > measured THEN 1 ELSE 0 END) AS late_over_measured
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA';
