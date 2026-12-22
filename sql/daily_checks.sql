-- Dated analysis passes over HISTORICAL_DAILY.

-- 2026-12-21 pass: NEWARK / AA — daily excess cancellations
SELECT event_day, scheduled, cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY event_day;
