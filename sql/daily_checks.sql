-- Dated analysis passes over HISTORICAL_DAILY.

-- 2026-12-21 pass: NEWARK / AA — daily excess cancellations
SELECT event_day, scheduled, cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-21 pass: NEWARK / AA — cancel rate vs control
SELECT SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct,
  ROUND(100.0 * SUM(control_cancelled)
        / SUM(control_scheduled), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA';

-- 2026-12-21 pass: CROWDSTRIKE / AA — cancel rate vs control
SELECT SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct,
  ROUND(100.0 * SUM(control_cancelled)
        / SUM(control_scheduled), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA';

-- 2026-12-21 pass: NOTAM / AA — recovery check vs control rate
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-21 pass: NEWARK / AA — worst cancellation day
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY cancelled DESC
LIMIT 1;

-- 2026-12-21 pass: CROWDSTRIKE / AA — operations summary
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA';

-- 2026-12-21 pass: NEWARK / DL — operations summary
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL';

-- 2026-12-21 pass: NEWARK / AA — cumulative excess cancellations
SELECT event_day,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        OVER (ORDER BY event_day)) AS cumulative_excess
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-21 pass: NOTAM / DL — worst cancellation day
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY cancelled DESC
LIMIT 1;

-- 2026-12-21 pass: NOTAM / DL — daily excess cancellations
SELECT event_day, scheduled, cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-21 pass: NOTAM / DL — daily cancel rate
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-21 pass: CROWDSTRIKE / DL — daily cancel rate
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-21 pass: NEWARK / DL — cumulative excess cancellations
SELECT event_day,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        OVER (ORDER BY event_day)) AS cumulative_excess
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-21 pass: CROWDSTRIKE / AA — daily cancel rate
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-21 pass: CROWDSTRIKE / DL — operations summary
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL';

-- 2026-12-21 pass: NEWARK / AA — operations summary
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA';

-- 2026-12-22 pass: CROWDSTRIKE / AA — daily late arrival share
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-23 pass: NEWARK / DL — cumulative excess cancellations
SELECT event_day,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        OVER (ORDER BY event_day)) AS cumulative_excess
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-23 pass: NEWARK / AA — daily cancel rate
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-24 pass: NOTAM / DL — operations summary
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL';

-- 2026-12-24 pass: NOTAM / DL — cancel rate above 25%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 25
ORDER BY event_day;

-- 2026-12-24 pass: CROWDSTRIKE / AA — daily cancel rate
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-24 pass: CROWDSTRIKE / AA — cancel rate above 20%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 20
ORDER BY event_day;

-- 2026-12-24 pass: CROWDSTRIKE / DL — excess cancellations above 5000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 5000
ORDER BY event_day;

-- 2026-12-24 pass: CROWDSTRIKE / AA — worst cancellation day
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY cancelled DESC
LIMIT 1;

-- 2026-12-24 pass: NOTAM / AA — late share above 30%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 30
ORDER BY event_day;

-- 2026-12-24 pass: NOTAM / DL — recovery check vs control rate
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-24 pass: NOTAM / DL — cancel rate above 10%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 10
ORDER BY event_day;

-- 2026-12-24 pass: CROWDSTRIKE / DL — cancel rate vs control
SELECT SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct,
  ROUND(100.0 * SUM(control_cancelled)
        / SUM(control_scheduled), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL';

-- 2026-12-24 pass: NOTAM / AA — excess cancellations above 500
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 500
ORDER BY event_day;

-- 2026-12-24 pass: CROWDSTRIKE / DL — worst cancellation day
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY cancelled DESC
LIMIT 1;

-- 2026-12-24 pass: NOTAM / DL — cancel rate above 5%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 5
ORDER BY event_day;

-- 2026-12-24 pass: NOTAM / AA — daily cancel rate
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-24 pass: NEWARK / DL — cancel rate above 10%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 10
ORDER BY event_day;

-- 2026-12-24 pass: NEWARK / AA — daily late arrival share
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-24 pass: NOTAM / AA — excess cancellations above 100
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 100
ORDER BY event_day;

-- 2026-12-24 pass: NOTAM / DL — daily late arrival share
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-24 pass: NOTAM / AA — cancel rate above 40%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 40
ORDER BY event_day;

-- 2026-12-24 pass: NEWARK / AA — cumulative excess cancellations
SELECT event_day,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        OVER (ORDER BY event_day)) AS cumulative_excess
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-24 pass: CROWDSTRIKE / AA — late share above 60%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 60
ORDER BY event_day;

-- 2026-12-24 pass: NEWARK / AA — cancel rate vs control
SELECT SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct,
  ROUND(100.0 * SUM(control_cancelled)
        / SUM(control_scheduled), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA';

-- 2026-12-24 pass: NOTAM / DL — late share above 10%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 10
ORDER BY event_day;

-- 2026-12-24 pass: NEWARK / DL — recovery check vs control rate
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-24 pass: NEWARK / DL — cancel rate above 20%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 20
ORDER BY event_day;

-- 2026-12-24 pass: NEWARK / DL — daily cancel rate
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-24 pass: NEWARK / AA — excess cancellations above 0
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 0
ORDER BY event_day;

-- 2026-12-24 pass: CROWDSTRIKE / DL — late share above 10%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 10
ORDER BY event_day;

-- 2026-12-24 pass: NOTAM / AA — operations summary
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA';

-- 2026-12-24 pass: CROWDSTRIKE / DL — late share above 50%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 50
ORDER BY event_day;

-- 2026-12-24 pass: NEWARK / AA — daily excess cancellations
SELECT event_day, scheduled, cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-24 pass: NEWARK / AA — late share above 10%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 10
ORDER BY event_day;

-- 2026-12-24 pass: CROWDSTRIKE / AA — cancel rate vs control
SELECT SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct,
  ROUND(100.0 * SUM(control_cancelled)
        / SUM(control_scheduled), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA';

-- 2026-12-24 pass: CROWDSTRIKE / DL — daily late arrival share
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-24 pass: NEWARK / AA — worst cancellation day
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY cancelled DESC
LIMIT 1;

-- 2026-12-24 pass: NEWARK / AA — cancel rate above 30%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 30
ORDER BY event_day;

-- 2026-12-24 pass: CROWDSTRIKE / DL — daily excess cancellations
SELECT event_day, scheduled, cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-24 pass: NEWARK / AA — late share above 50%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 50
ORDER BY event_day;

-- 2026-12-24 pass: CROWDSTRIKE / AA — cumulative excess cancellations
SELECT event_day,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        OVER (ORDER BY event_day)) AS cumulative_excess
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-24 pass: NOTAM / AA — worst cancellation day
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY cancelled DESC
LIMIT 1;

-- 2026-12-24 pass: CROWDSTRIKE / DL — cancel rate above 20%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 20
ORDER BY event_day;

-- 2026-12-24 pass: NEWARK / AA — operations summary
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA';

-- 2026-12-24 pass: NEWARK / AA — excess cancellations above 100
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 100
ORDER BY event_day;

-- 2026-12-24 pass: NOTAM / DL — daily excess cancellations
SELECT event_day, scheduled, cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-24 pass: NEWARK / DL — cancel rate above 30%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 30
ORDER BY event_day;

-- 2026-12-24 pass: NEWARK / DL — cumulative excess cancellations
SELECT event_day,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        OVER (ORDER BY event_day)) AS cumulative_excess
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-24 pass: NEWARK / DL — cancel rate above 5%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 5
ORDER BY event_day;

-- 2026-12-24 pass: NEWARK / AA — cancel rate above 25%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 25
ORDER BY event_day;

-- 2026-12-24 pass: NOTAM / AA — recovery check vs control rate
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-24 pass: NOTAM / DL — excess cancellations above 0
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 0
ORDER BY event_day;

-- 2026-12-24 pass: CROWDSTRIKE / AA — recovery check vs control rate
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-25 pass: CROWDSTRIKE / DL — excess cancellations above 0
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 0
ORDER BY event_day;

-- 2026-12-25 pass: NEWARK / DL — cumulative excess cancellations
SELECT event_day,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        OVER (ORDER BY event_day)) AS cumulative_excess
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-25 pass: CROWDSTRIKE / DL — late share above 10%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 10
ORDER BY event_day;

-- 2026-12-25 pass: NEWARK / DL — cancel rate vs control
SELECT SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct,
  ROUND(100.0 * SUM(control_cancelled)
        / SUM(control_scheduled), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL';

-- 2026-12-25 pass: NEWARK / DL — excess cancellations above 1000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 1000
ORDER BY event_day;

-- 2026-12-25 pass: NOTAM / DL — worst cancellation day
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY cancelled DESC
LIMIT 1;

-- 2026-12-25 pass: CROWDSTRIKE / AA — excess cancellations above 2000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 2000
ORDER BY event_day;

-- 2026-12-25 pass: NOTAM / DL — cancel rate vs control
SELECT SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct,
  ROUND(100.0 * SUM(control_cancelled)
        / SUM(control_scheduled), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL';

-- 2026-12-25 pass: CROWDSTRIKE / DL — cancel rate above 30%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 30
ORDER BY event_day;

-- 2026-12-25 pass: NEWARK / AA — worst cancellation day
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY cancelled DESC
LIMIT 1;

-- 2026-12-25 pass: CROWDSTRIKE / DL — cancel rate above 2%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 2
ORDER BY event_day;

-- 2026-12-25 pass: NEWARK / DL — operations summary
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL';

-- 2026-12-25 pass: NEWARK / AA — cancel rate above 20%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 20
ORDER BY event_day;

-- 2026-12-25 pass: NOTAM / DL — late share above 30%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 30
ORDER BY event_day;

-- 2026-12-25 pass: NEWARK / AA — recovery check vs control rate
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-25 pass: NOTAM / AA — excess cancellations above 100
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 100
ORDER BY event_day;

-- 2026-12-25 pass: CROWDSTRIKE / AA — recovery check vs control rate
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-25 pass: CROWDSTRIKE / DL — excess cancellations above 100
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 100
ORDER BY event_day;

-- 2026-12-25 pass: NEWARK / AA — daily late arrival share
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-25 pass: NOTAM / DL — late share above 60%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 60
ORDER BY event_day;

-- 2026-12-25 pass: NOTAM / DL — daily cancel rate
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-25 pass: NEWARK / AA — excess cancellations above 0
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 0
ORDER BY event_day;

-- 2026-12-25 pass: NEWARK / DL — excess cancellations above 500
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 500
ORDER BY event_day;

-- 2026-12-25 pass: NOTAM / AA — cancel rate vs control
SELECT SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct,
  ROUND(100.0 * SUM(control_cancelled)
        / SUM(control_scheduled), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA';

-- 2026-12-25 pass: CROWDSTRIKE / AA — excess cancellations above 500
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 500
ORDER BY event_day;

-- 2026-12-25 pass: CROWDSTRIKE / AA — cancel rate vs control
SELECT SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct,
  ROUND(100.0 * SUM(control_cancelled)
        / SUM(control_scheduled), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA';

-- 2026-12-25 pass: NEWARK / AA — cancel rate above 40%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 40
ORDER BY event_day;

-- 2026-12-25 pass: NOTAM / AA — daily cancel rate
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-25 pass: NEWARK / AA — late share above 30%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 30
ORDER BY event_day;

-- 2026-12-25 pass: CROWDSTRIKE / DL — late share above 20%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 20
ORDER BY event_day;

-- 2026-12-25 pass: CROWDSTRIKE / DL — worst cancellation day
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY cancelled DESC
LIMIT 1;

-- 2026-12-25 pass: NEWARK / DL — late share above 10%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 10
ORDER BY event_day;

-- 2026-12-25 pass: NOTAM / AA — cumulative excess cancellations
SELECT event_day,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        OVER (ORDER BY event_day)) AS cumulative_excess
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-25 pass: CROWDSTRIKE / AA — daily late arrival share
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-25 pass: CROWDSTRIKE / AA — cancel rate above 10%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 10
ORDER BY event_day;

-- 2026-12-25 pass: NOTAM / DL — late share above 20%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 20
ORDER BY event_day;

-- 2026-12-25 pass: NEWARK / AA — operations summary
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA';

-- 2026-12-25 pass: NOTAM / DL — cancel rate above 30%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 30
ORDER BY event_day;

-- 2026-12-25 pass: NEWARK / DL — cancel rate above 2%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 2
ORDER BY event_day;

-- 2026-12-25 pass: NOTAM / DL — cumulative excess cancellations
SELECT event_day,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        OVER (ORDER BY event_day)) AS cumulative_excess
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-25 pass: NEWARK / AA — late share above 50%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 50
ORDER BY event_day;

-- 2026-12-25 pass: CROWDSTRIKE / AA — daily excess cancellations
SELECT event_day, scheduled, cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-25 pass: CROWDSTRIKE / DL — late share above 30%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 30
ORDER BY event_day;

-- 2026-12-25 pass: CROWDSTRIKE / DL — operations summary
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL';

-- 2026-12-25 pass: NEWARK / DL — worst cancellation day
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY cancelled DESC
LIMIT 1;

-- 2026-12-25 pass: CROWDSTRIKE / AA — late share above 30%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 30
ORDER BY event_day;

-- 2026-12-25 pass: NEWARK / DL — recovery check vs control rate
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-25 pass: NOTAM / DL — excess cancellations above 5000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 5000
ORDER BY event_day;

-- 2026-12-26 pass: NEWARK / AA — late share above 10%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 10
ORDER BY event_day;

-- 2026-12-26 pass: CROWDSTRIKE / AA — cancel rate vs control
SELECT SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct,
  ROUND(100.0 * SUM(control_cancelled)
        / SUM(control_scheduled), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA';

-- 2026-12-26 pass: NEWARK / DL — late share above 60%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 60
ORDER BY event_day;

-- 2026-12-26 pass: NOTAM / AA — recovery check vs control rate
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-26 pass: NEWARK / DL — excess cancellations above 5000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 5000
ORDER BY event_day;

-- 2026-12-26 pass: NEWARK / AA — daily excess cancellations
SELECT event_day, scheduled, cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-26 pass: NEWARK / AA — cancel rate above 40%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 40
ORDER BY event_day;

-- 2026-12-26 pass: NOTAM / AA — daily late arrival share
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-26 pass: NOTAM / AA — late share above 50%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 50
ORDER BY event_day;

-- 2026-12-26 pass: CROWDSTRIKE / DL — worst cancellation day
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY cancelled DESC
LIMIT 1;

-- 2026-12-26 pass: NEWARK / AA — excess cancellations above 2000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 2000
ORDER BY event_day;

-- 2026-12-26 pass: CROWDSTRIKE / AA — late share above 60%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 60
ORDER BY event_day;

-- 2026-12-26 pass: CROWDSTRIKE / AA — cumulative excess cancellations
SELECT event_day,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        OVER (ORDER BY event_day)) AS cumulative_excess
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-26 pass: NEWARK / AA — cancel rate above 5%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 5
ORDER BY event_day;

-- 2026-12-26 pass: CROWDSTRIKE / AA — operations summary
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA';

-- 2026-12-26 pass: NOTAM / DL — excess cancellations above 1000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 1000
ORDER BY event_day;

-- 2026-12-26 pass: NOTAM / DL — daily late arrival share
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-26 pass: NOTAM / DL — cancel rate above 15%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 15
ORDER BY event_day;

-- 2026-12-26 pass: NEWARK / AA — operations summary
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA';

-- 2026-12-26 pass: CROWDSTRIKE / DL — late share above 10%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 10
ORDER BY event_day;

-- 2026-12-26 pass: NOTAM / AA — late share above 60%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 60
ORDER BY event_day;

-- 2026-12-26 pass: CROWDSTRIKE / DL — excess cancellations above 1000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 1000
ORDER BY event_day;

-- 2026-12-26 pass: NEWARK / DL — operations summary
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL';

-- 2026-12-26 pass: CROWDSTRIKE / DL — late share above 50%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 50
ORDER BY event_day;

-- 2026-12-26 pass: CROWDSTRIKE / DL — operations summary
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL';

-- 2026-12-26 pass: NOTAM / AA — excess cancellations above 0
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 0
ORDER BY event_day;

-- 2026-12-26 pass: CROWDSTRIKE / AA — late share above 30%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 30
ORDER BY event_day;

-- 2026-12-26 pass: NEWARK / DL — recovery check vs control rate
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-26 pass: NOTAM / DL — recovery check vs control rate
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-26 pass: NEWARK / AA — late share above 40%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 40
ORDER BY event_day;

-- 2026-12-26 pass: NEWARK / AA — daily cancel rate
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-26 pass: CROWDSTRIKE / AA — late share above 10%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 10
ORDER BY event_day;

-- 2026-12-26 pass: NEWARK / AA — cancel rate vs control
SELECT SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct,
  ROUND(100.0 * SUM(control_cancelled)
        / SUM(control_scheduled), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA';

-- 2026-12-26 pass: NEWARK / DL — late share above 30%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 30
ORDER BY event_day;

-- 2026-12-26 pass: NOTAM / AA — excess cancellations above 1000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 1000
ORDER BY event_day;

-- 2026-12-26 pass: NEWARK / AA — recovery check vs control rate
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-26 pass: NEWARK / AA — late share above 50%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 50
ORDER BY event_day;

-- 2026-12-26 pass: CROWDSTRIKE / AA — cancel rate above 20%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 20
ORDER BY event_day;

-- 2026-12-26 pass: CROWDSTRIKE / AA — excess cancellations above 2000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 2000
ORDER BY event_day;

-- 2026-12-26 pass: CROWDSTRIKE / DL — cumulative excess cancellations
SELECT event_day,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        OVER (ORDER BY event_day)) AS cumulative_excess
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-26 pass: NEWARK / DL — cancel rate above 30%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 30
ORDER BY event_day;

-- 2026-12-26 pass: NOTAM / AA — late share above 30%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 30
ORDER BY event_day;

-- 2026-12-26 pass: CROWDSTRIKE / AA — recovery check vs control rate
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-26 pass: NOTAM / AA — cancel rate above 2%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 2
ORDER BY event_day;

-- 2026-12-26 pass: NOTAM / AA — worst cancellation day
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY cancelled DESC
LIMIT 1;

-- 2026-12-26 pass: NEWARK / AA — excess cancellations above 5000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 5000
ORDER BY event_day;

-- 2026-12-26 pass: NEWARK / DL — cancel rate vs control
SELECT SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct,
  ROUND(100.0 * SUM(control_cancelled)
        / SUM(control_scheduled), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL';

-- 2026-12-26 pass: NEWARK / AA — excess cancellations above 0
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 0
ORDER BY event_day;

-- 2026-12-26 pass: NOTAM / DL — operations summary
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL';

-- 2026-12-26 pass: NEWARK / AA — excess cancellations above 100
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 100
ORDER BY event_day;

-- 2026-12-26 pass: NOTAM / DL — cancel rate above 10%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 10
ORDER BY event_day;

-- 2026-12-26 pass: CROWDSTRIKE / DL — daily excess cancellations
SELECT event_day, scheduled, cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-27 pass: CROWDSTRIKE / DL — excess cancellations above 1000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 1000
ORDER BY event_day;

-- 2026-12-27 pass: NOTAM / DL — cancel rate vs control
SELECT SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct,
  ROUND(100.0 * SUM(control_cancelled)
        / SUM(control_scheduled), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL';

-- 2026-12-27 pass: CROWDSTRIKE / DL — cancel rate above 20%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 20
ORDER BY event_day;

-- 2026-12-27 pass: NEWARK / DL — worst cancellation day
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY cancelled DESC
LIMIT 1;

-- 2026-12-27 pass: NOTAM / AA — cancel rate above 2%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 2
ORDER BY event_day;

-- 2026-12-27 pass: NOTAM / DL — daily late arrival share
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-27 pass: CROWDSTRIKE / AA — excess cancellations above 0
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 0
ORDER BY event_day;

-- 2026-12-27 pass: CROWDSTRIKE / DL — worst cancellation day
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY cancelled DESC
LIMIT 1;

-- 2026-12-27 pass: NOTAM / AA — excess cancellations above 1000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 1000
ORDER BY event_day;

-- 2026-12-27 pass: NOTAM / DL — daily excess cancellations
SELECT event_day, scheduled, cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-27 pass: NEWARK / AA — excess cancellations above 500
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 500
ORDER BY event_day;

-- 2026-12-27 pass: NEWARK / AA — cumulative excess cancellations
SELECT event_day,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        OVER (ORDER BY event_day)) AS cumulative_excess
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-27 pass: NOTAM / DL — late share above 30%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 30
ORDER BY event_day;

-- 2026-12-27 pass: NOTAM / AA — daily late arrival share
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-27 pass: NOTAM / DL — excess cancellations above 500
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 500
ORDER BY event_day;

-- 2026-12-27 pass: NOTAM / AA — daily excess cancellations
SELECT event_day, scheduled, cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-27 pass: NOTAM / AA — late share above 40%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 40
ORDER BY event_day;

-- 2026-12-27 pass: NEWARK / DL — cumulative excess cancellations
SELECT event_day,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        OVER (ORDER BY event_day)) AS cumulative_excess
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-27 pass: NOTAM / DL — late share above 40%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 40
ORDER BY event_day;

-- 2026-12-27 pass: CROWDSTRIKE / DL — daily cancel rate
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-27 pass: CROWDSTRIKE / AA — excess cancellations above 1000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 1000
ORDER BY event_day;

-- 2026-12-27 pass: NEWARK / DL — daily excess cancellations
SELECT event_day, scheduled, cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-27 pass: CROWDSTRIKE / AA — daily cancel rate
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-27 pass: CROWDSTRIKE / DL — cancel rate above 30%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 30
ORDER BY event_day;

-- 2026-12-27 pass: CROWDSTRIKE / AA — excess cancellations above 2000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 2000
ORDER BY event_day;

-- 2026-12-27 pass: CROWDSTRIKE / AA — operations summary
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA';

-- 2026-12-27 pass: CROWDSTRIKE / AA — cancel rate above 25%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 25
ORDER BY event_day;

-- 2026-12-27 pass: NEWARK / DL — operations summary
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL';

-- 2026-12-27 pass: NOTAM / AA — cancel rate above 25%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 25
ORDER BY event_day;

-- 2026-12-27 pass: CROWDSTRIKE / AA — recovery check vs control rate
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-27 pass: CROWDSTRIKE / AA — late share above 10%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 10
ORDER BY event_day;

-- 2026-12-27 pass: NEWARK / AA — late share above 10%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 10
ORDER BY event_day;

-- 2026-12-27 pass: CROWDSTRIKE / DL — cancel rate vs control
SELECT SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct,
  ROUND(100.0 * SUM(control_cancelled)
        / SUM(control_scheduled), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL';

-- 2026-12-27 pass: NEWARK / DL — cancel rate above 10%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 10
ORDER BY event_day;

-- 2026-12-27 pass: CROWDSTRIKE / DL — excess cancellations above 5000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 5000
ORDER BY event_day;

-- 2026-12-27 pass: NOTAM / DL — worst cancellation day
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY cancelled DESC
LIMIT 1;

-- 2026-12-27 pass: CROWDSTRIKE / AA — cancel rate above 5%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 5
ORDER BY event_day;

-- 2026-12-27 pass: NEWARK / AA — cancel rate above 5%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 5
ORDER BY event_day;

-- 2026-12-27 pass: NOTAM / DL — late share above 20%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 20
ORDER BY event_day;

-- 2026-12-27 pass: NEWARK / DL — excess cancellations above 100
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 100
ORDER BY event_day;

-- 2026-12-27 pass: NEWARK / AA — excess cancellations above 2000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 2000
ORDER BY event_day;

-- 2026-12-27 pass: NOTAM / AA — cumulative excess cancellations
SELECT event_day,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        OVER (ORDER BY event_day)) AS cumulative_excess
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-27 pass: CROWDSTRIKE / AA — cancel rate above 20%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 20
ORDER BY event_day;

-- 2026-12-27 pass: NEWARK / AA — recovery check vs control rate
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-27 pass: NEWARK / AA — late share above 50%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 50
ORDER BY event_day;

-- 2026-12-27 pass: NEWARK / DL — excess cancellations above 1000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 1000
ORDER BY event_day;

-- 2026-12-27 pass: CROWDSTRIKE / AA — late share above 60%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 60
ORDER BY event_day;

-- 2026-12-27 pass: NOTAM / DL — operations summary
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL';

-- 2026-12-27 pass: NEWARK / AA — daily excess cancellations
SELECT event_day, scheduled, cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-27 pass: CROWDSTRIKE / DL — excess cancellations above 0
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 0
ORDER BY event_day;

-- 2026-12-27 pass: CROWDSTRIKE / AA — late share above 30%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 30
ORDER BY event_day;

-- 2026-12-27 pass: NOTAM / AA — worst cancellation day
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY cancelled DESC
LIMIT 1;

-- 2026-12-27 pass: NOTAM / AA — cancel rate above 30%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 30
ORDER BY event_day;

-- 2026-12-27 pass: CROWDSTRIKE / DL — recovery check vs control rate
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-28 pass: CROWDSTRIKE / DL — late share above 10%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 10
ORDER BY event_day;

-- 2026-12-28 pass: NEWARK / DL — operations summary
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL';

-- 2026-12-28 pass: NOTAM / AA — excess cancellations above 500
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 500
ORDER BY event_day;

-- 2026-12-28 pass: CROWDSTRIKE / AA — operations summary
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA';

-- 2026-12-28 pass: CROWDSTRIKE / DL — excess cancellations above 2000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 2000
ORDER BY event_day;

-- 2026-12-28 pass: NOTAM / AA — cancel rate above 30%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 30
ORDER BY event_day;

-- 2026-12-28 pass: NEWARK / AA — recovery check vs control rate
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-28 pass: CROWDSTRIKE / AA — excess cancellations above 500
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 500
ORDER BY event_day;

-- 2026-12-28 pass: NEWARK / DL — cumulative excess cancellations
SELECT event_day,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        OVER (ORDER BY event_day)) AS cumulative_excess
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-28 pass: CROWDSTRIKE / AA — late share above 20%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 20
ORDER BY event_day;

-- 2026-12-28 pass: NEWARK / DL — worst cancellation day
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY cancelled DESC
LIMIT 1;

-- 2026-12-28 pass: NEWARK / AA — excess cancellations above 2000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 2000
ORDER BY event_day;

-- 2026-12-28 pass: NOTAM / DL — worst cancellation day
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY cancelled DESC
LIMIT 1;

-- 2026-12-28 pass: CROWDSTRIKE / AA — excess cancellations above 2000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 2000
ORDER BY event_day;

-- 2026-12-28 pass: NOTAM / DL — cancel rate vs control
SELECT SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct,
  ROUND(100.0 * SUM(control_cancelled)
        / SUM(control_scheduled), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL';

-- 2026-12-28 pass: CROWDSTRIKE / DL — excess cancellations above 100
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 100
ORDER BY event_day;

-- 2026-12-28 pass: CROWDSTRIKE / AA — cancel rate vs control
SELECT SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct,
  ROUND(100.0 * SUM(control_cancelled)
        / SUM(control_scheduled), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA';

-- 2026-12-28 pass: CROWDSTRIKE / DL — late share above 20%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 20
ORDER BY event_day;

-- 2026-12-28 pass: CROWDSTRIKE / AA — daily late arrival share
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-28 pass: NEWARK / DL — excess cancellations above 1000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 1000
ORDER BY event_day;

-- 2026-12-28 pass: NOTAM / AA — daily late arrival share
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-28 pass: NOTAM / DL — daily excess cancellations
SELECT event_day, scheduled, cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-28 pass: NEWARK / DL — cancel rate above 20%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 20
ORDER BY event_day;

-- 2026-12-28 pass: NOTAM / AA — worst cancellation day
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY cancelled DESC
LIMIT 1;

-- 2026-12-28 pass: NOTAM / DL — operations summary
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL';

-- 2026-12-28 pass: CROWDSTRIKE / DL — late share above 30%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 30
ORDER BY event_day;

-- 2026-12-28 pass: NOTAM / AA — recovery check vs control rate
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-28 pass: NEWARK / DL — cancel rate above 10%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 10
ORDER BY event_day;

-- 2026-12-28 pass: NOTAM / DL — daily late arrival share
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-28 pass: NEWARK / AA — late share above 20%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 20
ORDER BY event_day;

-- 2026-12-28 pass: NEWARK / AA — daily late arrival share
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-28 pass: NOTAM / DL — cancel rate above 20%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 20
ORDER BY event_day;

-- 2026-12-28 pass: CROWDSTRIKE / DL — cancel rate vs control
SELECT SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct,
  ROUND(100.0 * SUM(control_cancelled)
        / SUM(control_scheduled), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL';

-- 2026-12-28 pass: NOTAM / AA — excess cancellations above 0
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 0
ORDER BY event_day;

-- 2026-12-28 pass: CROWDSTRIKE / DL — operations summary
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL';

-- 2026-12-28 pass: CROWDSTRIKE / DL — late share above 60%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 60
ORDER BY event_day;

-- 2026-12-28 pass: NEWARK / DL — daily late arrival share
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-28 pass: NEWARK / AA — cancel rate above 10%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 10
ORDER BY event_day;

-- 2026-12-28 pass: NOTAM / DL — excess cancellations above 500
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 500
ORDER BY event_day;

-- 2026-12-28 pass: NEWARK / AA — cancel rate vs control
SELECT SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct,
  ROUND(100.0 * SUM(control_cancelled)
        / SUM(control_scheduled), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA';

-- 2026-12-28 pass: NOTAM / DL — cancel rate above 40%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 40
ORDER BY event_day;

-- 2026-12-28 pass: CROWDSTRIKE / DL — cancel rate above 2%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 2
ORDER BY event_day;

-- 2026-12-28 pass: NEWARK / DL — daily cancel rate
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-28 pass: NOTAM / AA — daily cancel rate
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-28 pass: NEWARK / AA — excess cancellations above 5000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 5000
ORDER BY event_day;

-- 2026-12-28 pass: CROWDSTRIKE / DL — excess cancellations above 1000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 1000
ORDER BY event_day;

-- 2026-12-28 pass: NOTAM / DL — late share above 60%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 60
ORDER BY event_day;

-- 2026-12-28 pass: NOTAM / DL — late share above 10%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 10
ORDER BY event_day;

-- 2026-12-28 pass: NEWARK / AA — late share above 30%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 30
ORDER BY event_day;

-- 2026-12-28 pass: NOTAM / DL — cancel rate above 2%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 2
ORDER BY event_day;

-- 2026-12-28 pass: CROWDSTRIKE / AA — daily excess cancellations
SELECT event_day, scheduled, cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-28 pass: CROWDSTRIKE / AA — excess cancellations above 5000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 5000
ORDER BY event_day;

-- 2026-12-28 pass: CROWDSTRIKE / DL — recovery check vs control rate
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-28 pass: NOTAM / AA — excess cancellations above 2000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 2000
ORDER BY event_day;

-- 2026-12-28 pass: NOTAM / DL — cumulative excess cancellations
SELECT event_day,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        OVER (ORDER BY event_day)) AS cumulative_excess
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-28 pass: NEWARK / DL — cancel rate above 2%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 2
ORDER BY event_day;

-- 2026-12-28 pass: NEWARK / AA — cumulative excess cancellations
SELECT event_day,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        OVER (ORDER BY event_day)) AS cumulative_excess
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-28 pass: NEWARK / AA — excess cancellations above 0
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 0
ORDER BY event_day;

-- 2026-12-29 pass: CROWDSTRIKE / DL — excess cancellations above 1000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 1000
ORDER BY event_day;

-- 2026-12-29 pass: NOTAM / DL — daily excess cancellations
SELECT event_day, scheduled, cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-29 pass: NOTAM / DL — cancel rate above 15%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 15
ORDER BY event_day;

-- 2026-12-29 pass: NEWARK / AA — recovery check vs control rate
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-29 pass: NOTAM / DL — cancel rate above 25%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 25
ORDER BY event_day;

-- 2026-12-29 pass: NEWARK / DL — cumulative excess cancellations
SELECT event_day,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        OVER (ORDER BY event_day)) AS cumulative_excess
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-29 pass: NOTAM / DL — late share above 40%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 40
ORDER BY event_day;

-- 2026-12-29 pass: CROWDSTRIKE / AA — daily excess cancellations
SELECT event_day, scheduled, cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-29 pass: CROWDSTRIKE / AA — cancel rate above 2%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 2
ORDER BY event_day;

-- 2026-12-29 pass: NEWARK / DL — operations summary
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL';

-- 2026-12-29 pass: NOTAM / AA — late share above 60%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 60
ORDER BY event_day;

-- 2026-12-29 pass: CROWDSTRIKE / DL — worst cancellation day
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY cancelled DESC
LIMIT 1;

-- 2026-12-29 pass: CROWDSTRIKE / AA — cancel rate above 40%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 40
ORDER BY event_day;

-- 2026-12-29 pass: CROWDSTRIKE / DL — daily late arrival share
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-29 pass: NOTAM / DL — late share above 60%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 60
ORDER BY event_day;

-- 2026-12-29 pass: NOTAM / AA — worst cancellation day
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY cancelled DESC
LIMIT 1;

-- 2026-12-29 pass: NOTAM / DL — cancel rate above 40%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 40
ORDER BY event_day;

-- 2026-12-29 pass: NEWARK / AA — daily late arrival share
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-29 pass: CROWDSTRIKE / DL — operations summary
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL';

-- 2026-12-29 pass: NOTAM / DL — excess cancellations above 100
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 100
ORDER BY event_day;

-- 2026-12-29 pass: CROWDSTRIKE / DL — recovery check vs control rate
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-29 pass: NEWARK / DL — cancel rate above 5%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 5
ORDER BY event_day;

-- 2026-12-29 pass: CROWDSTRIKE / AA — daily cancel rate
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-29 pass: CROWDSTRIKE / DL — excess cancellations above 2000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 2000
ORDER BY event_day;

-- 2026-12-29 pass: NOTAM / DL — daily late arrival share
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-29 pass: NEWARK / AA — late share above 10%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 10
ORDER BY event_day;

-- 2026-12-29 pass: CROWDSTRIKE / AA — operations summary
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA';

-- 2026-12-29 pass: CROWDSTRIKE / AA — excess cancellations above 500
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 500
ORDER BY event_day;

-- 2026-12-29 pass: NEWARK / AA — daily cancel rate
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-29 pass: CROWDSTRIKE / DL — late share above 40%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 40
ORDER BY event_day;

-- 2026-12-29 pass: NOTAM / DL — cancel rate above 30%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 30
ORDER BY event_day;

-- 2026-12-29 pass: CROWDSTRIKE / DL — cumulative excess cancellations
SELECT event_day,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        OVER (ORDER BY event_day)) AS cumulative_excess
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-29 pass: NOTAM / DL — late share above 50%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 50
ORDER BY event_day;

-- 2026-12-29 pass: NEWARK / AA — cancel rate above 40%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 40
ORDER BY event_day;

-- 2026-12-29 pass: NEWARK / DL — daily cancel rate
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-29 pass: NOTAM / AA — cancel rate above 25%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 25
ORDER BY event_day;

-- 2026-12-29 pass: NOTAM / AA — daily excess cancellations
SELECT event_day, scheduled, cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-29 pass: CROWDSTRIKE / DL — late share above 50%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 50
ORDER BY event_day;

-- 2026-12-29 pass: NEWARK / DL — worst cancellation day
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY cancelled DESC
LIMIT 1;

-- 2026-12-29 pass: NOTAM / DL — excess cancellations above 5000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 5000
ORDER BY event_day;

-- 2026-12-29 pass: CROWDSTRIKE / DL — cancel rate vs control
SELECT SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct,
  ROUND(100.0 * SUM(control_cancelled)
        / SUM(control_scheduled), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL';

-- 2026-12-29 pass: NEWARK / AA — late share above 20%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 20
ORDER BY event_day;

-- 2026-12-29 pass: CROWDSTRIKE / AA — recovery check vs control rate
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-29 pass: NOTAM / DL — cancel rate vs control
SELECT SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct,
  ROUND(100.0 * SUM(control_cancelled)
        / SUM(control_scheduled), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL';

-- 2026-12-29 pass: CROWDSTRIKE / DL — late share above 30%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 30
ORDER BY event_day;

-- 2026-12-29 pass: NOTAM / DL — operations summary
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL';

-- 2026-12-29 pass: CROWDSTRIKE / DL — excess cancellations above 100
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 100
ORDER BY event_day;

-- 2026-12-29 pass: NOTAM / DL — excess cancellations above 1000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 1000
ORDER BY event_day;

-- 2026-12-29 pass: CROWDSTRIKE / AA — daily late arrival share
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-29 pass: NEWARK / AA — excess cancellations above 1000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 1000
ORDER BY event_day;

-- 2026-12-29 pass: NEWARK / AA — daily excess cancellations
SELECT event_day, scheduled, cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-29 pass: NOTAM / DL — excess cancellations above 2000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 2000
ORDER BY event_day;

-- 2026-12-29 pass: NEWARK / DL — daily late arrival share
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-29 pass: CROWDSTRIKE / AA — excess cancellations above 5000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 5000
ORDER BY event_day;

-- 2026-12-29 pass: CROWDSTRIKE / AA — cumulative excess cancellations
SELECT event_day,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        OVER (ORDER BY event_day)) AS cumulative_excess
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-29 pass: NOTAM / AA — cancel rate above 20%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 20
ORDER BY event_day;

-- 2026-12-29 pass: NEWARK / AA — operations summary
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA';

-- 2026-12-29 pass: CROWDSTRIKE / DL — cancel rate above 30%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 30
ORDER BY event_day;

-- 2026-12-29 pass: CROWDSTRIKE / DL — daily excess cancellations
SELECT event_day, scheduled, cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-29 pass: CROWDSTRIKE / AA — late share above 10%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 10
ORDER BY event_day;

-- 2026-12-29 pass: NEWARK / DL — daily excess cancellations
SELECT event_day, scheduled, cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-29 pass: NOTAM / AA — excess cancellations above 5000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 5000
ORDER BY event_day;

-- 2026-12-29 pass: NOTAM / AA — late share above 10%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 10
ORDER BY event_day;

-- 2026-12-29 pass: NEWARK / DL — cancel rate vs control
SELECT SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct,
  ROUND(100.0 * SUM(control_cancelled)
        / SUM(control_scheduled), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL';

-- 2026-12-29 pass: NEWARK / DL — excess cancellations above 0
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 0
ORDER BY event_day;

-- 2026-12-29 pass: NEWARK / AA — cancel rate above 10%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 10
ORDER BY event_day;

-- 2026-12-30 pass: NEWARK / AA — late share above 50%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 50
ORDER BY event_day;

-- 2026-12-30 pass: NEWARK / AA — daily excess cancellations
SELECT event_day, scheduled, cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-30 pass: CROWDSTRIKE / DL — cancel rate above 25%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 25
ORDER BY event_day;

-- 2026-12-30 pass: NOTAM / DL — daily excess cancellations
SELECT event_day, scheduled, cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-30 pass: NOTAM / AA — cancel rate above 2%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 2
ORDER BY event_day;

-- 2026-12-30 pass: CROWDSTRIKE / AA — cumulative excess cancellations
SELECT event_day,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        OVER (ORDER BY event_day)) AS cumulative_excess
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-30 pass: NOTAM / DL — late share above 60%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 60
ORDER BY event_day;

-- 2026-12-30 pass: CROWDSTRIKE / AA — operations summary
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA';

-- 2026-12-30 pass: NOTAM / DL — late share above 40%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 40
ORDER BY event_day;

-- 2026-12-30 pass: CROWDSTRIKE / DL — worst cancellation day
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY cancelled DESC
LIMIT 1;

-- 2026-12-30 pass: CROWDSTRIKE / DL — late share above 40%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 40
ORDER BY event_day;

-- 2026-12-30 pass: CROWDSTRIKE / DL — cancel rate above 30%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 30
ORDER BY event_day;

-- 2026-12-30 pass: CROWDSTRIKE / AA — cancel rate vs control
SELECT SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct,
  ROUND(100.0 * SUM(control_cancelled)
        / SUM(control_scheduled), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA';

-- 2026-12-30 pass: NEWARK / AA — excess cancellations above 500
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 500
ORDER BY event_day;

-- 2026-12-30 pass: NOTAM / DL — operations summary
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL';

-- 2026-12-30 pass: CROWDSTRIKE / DL — late share above 30%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 30
ORDER BY event_day;

-- 2026-12-30 pass: CROWDSTRIKE / DL — cancel rate above 10%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 10
ORDER BY event_day;

-- 2026-12-30 pass: NEWARK / DL — recovery check vs control rate
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-30 pass: CROWDSTRIKE / AA — cancel rate above 10%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 10
ORDER BY event_day;

-- 2026-12-30 pass: NOTAM / DL — daily cancel rate
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-30 pass: NOTAM / DL — cumulative excess cancellations
SELECT event_day,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        OVER (ORDER BY event_day)) AS cumulative_excess
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-30 pass: NEWARK / DL — late share above 30%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 30
ORDER BY event_day;

-- 2026-12-30 pass: NOTAM / AA — worst cancellation day
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY cancelled DESC
LIMIT 1;

-- 2026-12-30 pass: CROWDSTRIKE / DL — excess cancellations above 2000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 2000
ORDER BY event_day;

-- 2026-12-30 pass: NOTAM / AA — daily excess cancellations
SELECT event_day, scheduled, cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-30 pass: NOTAM / DL — late share above 50%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 50
ORDER BY event_day;

-- 2026-12-30 pass: NEWARK / AA — cancel rate above 40%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 40
ORDER BY event_day;

-- 2026-12-30 pass: CROWDSTRIKE / AA — cancel rate above 30%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 30
ORDER BY event_day;

-- 2026-12-30 pass: NEWARK / DL — late share above 10%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 10
ORDER BY event_day;

-- 2026-12-30 pass: NEWARK / DL — cancel rate vs control
SELECT SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct,
  ROUND(100.0 * SUM(control_cancelled)
        / SUM(control_scheduled), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL';

-- 2026-12-30 pass: NEWARK / AA — excess cancellations above 2000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 2000
ORDER BY event_day;

-- 2026-12-30 pass: CROWDSTRIKE / AA — daily excess cancellations
SELECT event_day, scheduled, cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-30 pass: CROWDSTRIKE / DL — late share above 10%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 10
ORDER BY event_day;

-- 2026-12-30 pass: NEWARK / DL — worst cancellation day
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY cancelled DESC
LIMIT 1;

-- 2026-12-30 pass: NOTAM / AA — cancel rate above 30%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 30
ORDER BY event_day;

-- 2026-12-30 pass: NEWARK / DL — cancel rate above 40%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 40
ORDER BY event_day;

-- 2026-12-30 pass: NEWARK / AA — cumulative excess cancellations
SELECT event_day,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        OVER (ORDER BY event_day)) AS cumulative_excess
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-30 pass: CROWDSTRIKE / AA — excess cancellations above 0
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 0
ORDER BY event_day;

-- 2026-12-30 pass: NOTAM / AA — cancel rate above 20%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 20
ORDER BY event_day;

-- 2026-12-30 pass: NEWARK / DL — cumulative excess cancellations
SELECT event_day,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        OVER (ORDER BY event_day)) AS cumulative_excess
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-30 pass: NOTAM / AA — late share above 10%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 10
ORDER BY event_day;

-- 2026-12-30 pass: CROWDSTRIKE / AA — recovery check vs control rate
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-30 pass: CROWDSTRIKE / AA — late share above 40%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 40
ORDER BY event_day;

-- 2026-12-30 pass: NOTAM / DL — daily late arrival share
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-30 pass: NEWARK / DL — cancel rate above 15%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 15
ORDER BY event_day;

-- 2026-12-30 pass: NEWARK / DL — cancel rate above 2%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 2
ORDER BY event_day;

-- 2026-12-30 pass: CROWDSTRIKE / DL — recovery check vs control rate
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-30 pass: NOTAM / AA — cumulative excess cancellations
SELECT event_day,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        OVER (ORDER BY event_day)) AS cumulative_excess
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-30 pass: NEWARK / AA — cancel rate above 25%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 25
ORDER BY event_day;

-- 2026-12-30 pass: NOTAM / AA — cancel rate vs control
SELECT SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct,
  ROUND(100.0 * SUM(control_cancelled)
        / SUM(control_scheduled), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA';

-- 2026-12-30 pass: NEWARK / AA — excess cancellations above 5000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 5000
ORDER BY event_day;

-- 2026-12-30 pass: NEWARK / DL — cancel rate above 5%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 5
ORDER BY event_day;

-- 2026-12-30 pass: CROWDSTRIKE / AA — worst cancellation day
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY cancelled DESC
LIMIT 1;

-- 2026-12-30 pass: NEWARK / DL — excess cancellations above 2000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 2000
ORDER BY event_day;

-- 2026-12-30 pass: NOTAM / AA — recovery check vs control rate
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-30 pass: NOTAM / DL — late share above 20%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 20
ORDER BY event_day;

-- 2026-12-30 pass: NOTAM / AA — late share above 50%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 50
ORDER BY event_day;

-- 2026-12-30 pass: NEWARK / DL — operations summary
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL';

-- 2026-12-30 pass: NOTAM / DL — excess cancellations above 5000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 5000
ORDER BY event_day;

-- 2026-12-30 pass: NEWARK / AA — operations summary
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA';

-- 2026-12-30 pass: CROWDSTRIKE / DL — excess cancellations above 500
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 500
ORDER BY event_day;

-- 2026-12-30 pass: NEWARK / DL — late share above 40%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 40
ORDER BY event_day;

-- 2026-12-30 pass: NOTAM / AA — late share above 60%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 60
ORDER BY event_day;

-- 2026-12-30 pass: NOTAM / DL — cancel rate above 30%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 30
ORDER BY event_day;

-- 2026-12-30 pass: CROWDSTRIKE / DL — operations summary
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL';

-- 2026-12-30 pass: NEWARK / AA — excess cancellations above 1000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 1000
ORDER BY event_day;

-- 2026-12-30 pass: NEWARK / DL — late share above 20%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 20
ORDER BY event_day;

-- 2026-12-30 pass: NEWARK / DL — daily late arrival share
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-31 pass: CROWDSTRIKE / AA — worst cancellation day
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY cancelled DESC
LIMIT 1;

-- 2026-12-31 pass: CROWDSTRIKE / AA — cancel rate above 15%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 15
ORDER BY event_day;

-- 2026-12-31 pass: NOTAM / AA — cancel rate vs control
SELECT SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct,
  ROUND(100.0 * SUM(control_cancelled)
        / SUM(control_scheduled), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA';

-- 2026-12-31 pass: NOTAM / DL — excess cancellations above 1000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 1000
ORDER BY event_day;

-- 2026-12-31 pass: NEWARK / DL — operations summary
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL';

-- 2026-12-31 pass: NOTAM / AA — cancel rate above 30%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 30
ORDER BY event_day;

-- 2026-12-31 pass: NOTAM / DL — operations summary
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL';

-- 2026-12-31 pass: NEWARK / AA — late share above 20%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 20
ORDER BY event_day;

-- 2026-12-31 pass: CROWDSTRIKE / DL — cancel rate vs control
SELECT SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct,
  ROUND(100.0 * SUM(control_cancelled)
        / SUM(control_scheduled), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL';

-- 2026-12-31 pass: NEWARK / AA — cancel rate above 5%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 5
ORDER BY event_day;

-- 2026-12-31 pass: NEWARK / AA — worst cancellation day
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY cancelled DESC
LIMIT 1;

-- 2026-12-31 pass: CROWDSTRIKE / AA — excess cancellations above 0
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 0
ORDER BY event_day;

-- 2026-12-31 pass: CROWDSTRIKE / DL — cumulative excess cancellations
SELECT event_day,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        OVER (ORDER BY event_day)) AS cumulative_excess
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-31 pass: NEWARK / DL — daily excess cancellations
SELECT event_day, scheduled, cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-31 pass: CROWDSTRIKE / AA — cancel rate above 30%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 30
ORDER BY event_day;

-- 2026-12-31 pass: CROWDSTRIKE / DL — operations summary
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL';

-- 2026-12-31 pass: NEWARK / DL — daily late arrival share
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-31 pass: NEWARK / AA — cancel rate above 15%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 15
ORDER BY event_day;

-- 2026-12-31 pass: NEWARK / DL — recovery check vs control rate
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-31 pass: NOTAM / DL — excess cancellations above 100
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 100
ORDER BY event_day;

-- 2026-12-31 pass: NOTAM / DL — cancel rate vs control
SELECT SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct,
  ROUND(100.0 * SUM(control_cancelled)
        / SUM(control_scheduled), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL';

-- 2026-12-31 pass: NOTAM / AA — late share above 50%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 50
ORDER BY event_day;

-- 2026-12-31 pass: NOTAM / DL — worst cancellation day
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY cancelled DESC
LIMIT 1;

-- 2026-12-31 pass: NEWARK / DL — late share above 20%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 20
ORDER BY event_day;

-- 2026-12-31 pass: NOTAM / DL — late share above 50%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 50
ORDER BY event_day;

-- 2026-12-31 pass: CROWDSTRIKE / DL — daily excess cancellations
SELECT event_day, scheduled, cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-31 pass: NOTAM / AA — cancel rate above 10%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 10
ORDER BY event_day;

-- 2026-12-31 pass: NOTAM / AA — daily excess cancellations
SELECT event_day, scheduled, cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-31 pass: NEWARK / AA — cancel rate above 20%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 20
ORDER BY event_day;

-- 2026-12-31 pass: NEWARK / DL — cumulative excess cancellations
SELECT event_day,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        OVER (ORDER BY event_day)) AS cumulative_excess
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-31 pass: NEWARK / AA — cancel rate vs control
SELECT SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct,
  ROUND(100.0 * SUM(control_cancelled)
        / SUM(control_scheduled), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA';

-- 2026-12-31 pass: NEWARK / DL — cancel rate above 40%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 40
ORDER BY event_day;

-- 2026-12-31 pass: CROWDSTRIKE / AA — recovery check vs control rate
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-31 pass: NEWARK / AA — excess cancellations above 1000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 1000
ORDER BY event_day;

-- 2026-12-31 pass: CROWDSTRIKE / DL — recovery check vs control rate
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-31 pass: CROWDSTRIKE / AA — cancel rate above 40%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 40
ORDER BY event_day;

-- 2026-12-31 pass: CROWDSTRIKE / AA — excess cancellations above 100
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 100
ORDER BY event_day;

-- 2026-12-31 pass: CROWDSTRIKE / AA — daily excess cancellations
SELECT event_day, scheduled, cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-31 pass: NOTAM / AA — excess cancellations above 5000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 5000
ORDER BY event_day;

-- 2026-12-31 pass: CROWDSTRIKE / DL — excess cancellations above 2000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 2000
ORDER BY event_day;

-- 2026-12-31 pass: NOTAM / AA — daily cancel rate
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-31 pass: NEWARK / AA — excess cancellations above 500
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 500
ORDER BY event_day;

-- 2026-12-31 pass: NOTAM / AA — operations summary
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA';

-- 2026-12-31 pass: CROWDSTRIKE / AA — late share above 50%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 50
ORDER BY event_day;

-- 2026-12-31 pass: NEWARK / AA — cumulative excess cancellations
SELECT event_day,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        OVER (ORDER BY event_day)) AS cumulative_excess
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-31 pass: NOTAM / AA — excess cancellations above 100
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 100
ORDER BY event_day;

-- 2026-12-31 pass: NOTAM / DL — cumulative excess cancellations
SELECT event_day,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        OVER (ORDER BY event_day)) AS cumulative_excess
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-31 pass: NOTAM / DL — excess cancellations above 2000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 2000
ORDER BY event_day;

-- 2026-12-31 pass: NOTAM / DL — daily excess cancellations
SELECT event_day, scheduled, cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-31 pass: CROWDSTRIKE / DL — late share above 50%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 50
ORDER BY event_day;

-- 2026-12-31 pass: NOTAM / AA — cancel rate above 40%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 40
ORDER BY event_day;

-- 2026-12-31 pass: CROWDSTRIKE / DL — cancel rate above 10%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 10
ORDER BY event_day;

-- 2026-12-31 pass: CROWDSTRIKE / AA — late share above 60%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 60
ORDER BY event_day;

-- 2026-12-31 pass: NEWARK / AA — daily cancel rate
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY event_day;

-- 2026-12-31 pass: NOTAM / DL — recovery check vs control rate
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY event_day;

-- 2026-12-31 pass: NOTAM / DL — cancel rate above 15%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 15
ORDER BY event_day;

-- 2026-12-31 pass: NOTAM / DL — cancel rate above 20%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 20
ORDER BY event_day;

-- 2026-12-31 pass: NEWARK / DL — late share above 10%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 10
ORDER BY event_day;

-- 2026-12-31 pass: NEWARK / DL — cancel rate vs control
SELECT SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct,
  ROUND(100.0 * SUM(control_cancelled)
        / SUM(control_scheduled), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL';

-- 2026-12-31 pass: NOTAM / DL — late share above 20%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 20
ORDER BY event_day;

-- 2026-12-31 pass: NOTAM / AA — recovery check vs control rate
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY event_day;

-- 2027-01-01 pass: NEWARK / AA — daily late arrival share
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY event_day;

-- 2027-01-01 pass: NOTAM / AA — late share above 50%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 50
ORDER BY event_day;

-- 2027-01-01 pass: CROWDSTRIKE / AA — daily excess cancellations
SELECT event_day, scheduled, cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;

-- 2027-01-01 pass: NOTAM / AA — excess cancellations above 5000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 5000
ORDER BY event_day;

-- 2027-01-01 pass: CROWDSTRIKE / DL — recovery check vs control rate
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY event_day;

-- 2027-01-01 pass: NEWARK / DL — excess cancellations above 100
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 100
ORDER BY event_day;

-- 2027-01-01 pass: NEWARK / AA — operations summary
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA';

-- 2027-01-01 pass: NEWARK / AA — excess cancellations above 100
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 100
ORDER BY event_day;

-- 2027-01-01 pass: CROWDSTRIKE / DL — daily excess cancellations
SELECT event_day, scheduled, cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY event_day;

-- 2027-01-01 pass: NEWARK / DL — late share above 10%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 10
ORDER BY event_day;

-- 2027-01-01 pass: NEWARK / DL — daily late arrival share
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY event_day;

-- 2027-01-01 pass: NEWARK / DL — excess cancellations above 2000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 2000
ORDER BY event_day;

-- 2027-01-01 pass: NOTAM / AA — daily cancel rate
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY event_day;

-- 2027-01-01 pass: CROWDSTRIKE / AA — cancel rate above 40%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 40
ORDER BY event_day;

-- 2027-01-01 pass: NOTAM / DL — daily excess cancellations
SELECT event_day, scheduled, cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY event_day;

-- 2027-01-01 pass: CROWDSTRIKE / AA — late share above 10%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 10
ORDER BY event_day;

-- 2027-01-01 pass: NOTAM / AA — cumulative excess cancellations
SELECT event_day,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        OVER (ORDER BY event_day)) AS cumulative_excess
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY event_day;

-- 2027-01-01 pass: NOTAM / AA — late share above 10%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 10
ORDER BY event_day;

-- 2027-01-01 pass: NEWARK / DL — daily cancel rate
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY event_day;

-- 2027-01-01 pass: NEWARK / AA — excess cancellations above 500
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 500
ORDER BY event_day;

-- 2027-01-01 pass: CROWDSTRIKE / AA — cancel rate vs control
SELECT SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct,
  ROUND(100.0 * SUM(control_cancelled)
        / SUM(control_scheduled), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA';

-- 2027-01-01 pass: NOTAM / AA — late share above 20%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 20
ORDER BY event_day;

-- 2027-01-01 pass: NEWARK / AA — cumulative excess cancellations
SELECT event_day,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        OVER (ORDER BY event_day)) AS cumulative_excess
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY event_day;

-- 2027-01-01 pass: CROWDSTRIKE / DL — late share above 10%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 10
ORDER BY event_day;

-- 2027-01-01 pass: CROWDSTRIKE / DL — daily cancel rate
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY event_day;

-- 2027-01-01 pass: NEWARK / AA — late share above 40%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 40
ORDER BY event_day;

-- 2027-01-01 pass: NEWARK / AA — daily excess cancellations
SELECT event_day, scheduled, cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY event_day;

-- 2027-01-01 pass: CROWDSTRIKE / AA — excess cancellations above 0
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 0
ORDER BY event_day;

-- 2027-01-01 pass: NOTAM / DL — recovery check vs control rate
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY event_day;

-- 2027-01-01 pass: NOTAM / DL — daily cancel rate
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY event_day;

-- 2027-01-01 pass: NOTAM / AA — worst cancellation day
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY cancelled DESC
LIMIT 1;

-- 2027-01-01 pass: CROWDSTRIKE / AA — late share above 50%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 50
ORDER BY event_day;

-- 2027-01-01 pass: CROWDSTRIKE / DL — cumulative excess cancellations
SELECT event_day,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        OVER (ORDER BY event_day)) AS cumulative_excess
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY event_day;

-- 2027-01-01 pass: NEWARK / AA — cancel rate above 40%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 40
ORDER BY event_day;

-- 2027-01-01 pass: CROWDSTRIKE / AA — cancel rate above 25%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 25
ORDER BY event_day;

-- 2027-01-01 pass: NOTAM / DL — excess cancellations above 5000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 5000
ORDER BY event_day;

-- 2027-01-01 pass: NOTAM / DL — late share above 10%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 10
ORDER BY event_day;

-- 2027-01-01 pass: CROWDSTRIKE / AA — worst cancellation day
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY cancelled DESC
LIMIT 1;

-- 2027-01-01 pass: NEWARK / DL — late share above 40%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 40
ORDER BY event_day;

-- 2027-01-01 pass: CROWDSTRIKE / AA — recovery check vs control rate
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;

-- 2027-01-01 pass: NOTAM / AA — late share above 60%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 60
ORDER BY event_day;

-- 2027-01-01 pass: NEWARK / DL — cancel rate vs control
SELECT SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct,
  ROUND(100.0 * SUM(control_cancelled)
        / SUM(control_scheduled), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL';

-- 2027-01-01 pass: NOTAM / DL — cancel rate above 15%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 15
ORDER BY event_day;

-- 2027-01-01 pass: NEWARK / DL — worst cancellation day
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY cancelled DESC
LIMIT 1;

-- 2027-01-01 pass: NOTAM / DL — late share above 30%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 30
ORDER BY event_day;

-- 2027-01-01 pass: NEWARK / AA — daily cancel rate
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY event_day;

-- 2027-01-01 pass: NEWARK / AA — cancel rate above 5%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 5
ORDER BY event_day;

-- 2027-01-01 pass: CROWDSTRIKE / AA — daily late arrival share
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;

-- 2027-01-01 pass: NOTAM / AA — excess cancellations above 2000
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 2000
ORDER BY event_day;

-- 2027-01-01 pass: NEWARK / AA — worst cancellation day
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY cancelled DESC
LIMIT 1;

-- 2027-01-01 pass: NEWARK / AA — late share above 10%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND 100.0 * late / NULLIF(measured, 0) > 10
ORDER BY event_day;

-- 2027-01-01 pass: CROWDSTRIKE / AA — cancel rate above 15%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 15
ORDER BY event_day;

-- 2027-01-01 pass: CROWDSTRIKE / DL — daily late arrival share
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY event_day;

-- 2027-01-01 pass: CROWDSTRIKE / DL — excess cancellations above 500
SELECT event_day, scheduled, cancelled, control_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
  AND cancelled - (control_cancelled * 1.0 / NULLIF(control_scheduled, 0)) * scheduled > 500
ORDER BY event_day;

-- 2027-01-01 pass: NOTAM / AA — recovery check vs control rate
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY event_day;

-- 2027-01-01 pass: CROWDSTRIKE / DL — operations summary
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL';

-- 2027-01-01 pass: NOTAM / DL — late share above 40%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 40
ORDER BY event_day;

-- 2027-01-01 pass: NOTAM / AA — daily late arrival share
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY event_day;

-- 2027-01-01 pass: NOTAM / DL — cancel rate above 40%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 40
ORDER BY event_day;

-- 2027-01-01 pass: NOTAM / DL — late share above 20%
SELECT event_day, measured, late
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
  AND 100.0 * late / NULLIF(measured, 0) > 20
ORDER BY event_day;

-- 2027-01-01 pass: NEWARK / DL — cancel rate above 15%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 15
ORDER BY event_day;

-- 2027-01-01 pass: NOTAM / DL — cancel rate vs control
SELECT SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct,
  ROUND(100.0 * SUM(control_cancelled)
        / SUM(control_scheduled), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL';

-- 2027-01-01 pass: CROWDSTRIKE / AA — daily cancel rate
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;

-- 2027-01-01 pass: NEWARK / AA — cancel rate above 10%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 10
ORDER BY event_day;

-- 2027-01-01 pass: NEWARK / DL — cancel rate above 40%
SELECT event_day, scheduled, cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
  AND 100.0 * cancelled / NULLIF(scheduled, 0) > 40
ORDER BY event_day;
