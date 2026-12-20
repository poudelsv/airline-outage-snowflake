-- CROWDSTRIKE / AA deep dive: day-by-day actual vs control.
-- Added 2026-12-19.
SELECT event_day, scheduled, cancelled, diverted,
  control_scheduled, control_cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;
