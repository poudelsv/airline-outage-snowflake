-- NOTAM / AA daily view for the demo and ad-hoc checks.
-- Added 2026-12-19.
CREATE OR REPLACE VIEW NOTAM_AA_DAILY AS
SELECT event_day, scheduled, cancelled, diverted, measured, late,
  control_scheduled, control_cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA';
