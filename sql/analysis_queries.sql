-- Shared analysis queries for the airline outage study.
-- HISTORICAL_DAILY is the secure view from
-- airline_outages_load_and_analysis.sql.
-- CROWDSTRIKE / DL — daily late arrival share (added 2026-12-18)
-- CROWDSTRIKE / DL: late arrival share by day.
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY event_day;
-- CROWDSTRIKE / DL — daily diversions (added 2026-12-18)
-- CROWDSTRIKE / DL: diversions by day.
SELECT event_day, scheduled, diverted,
  ROUND(100.0 * diverted / NULLIF(scheduled, 0), 2) AS diversion_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY event_day;
-- CROWDSTRIKE / DL — recovery check vs control rate (added 2026-12-18)
-- CROWDSTRIKE / DL: days still above the control cancel rate.
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct,
  CASE WHEN cancelled * 1.0 / NULLIF(scheduled, 0)
            > control_cancelled * 1.0 / NULLIF(control_scheduled, 0)
       THEN 'above control' ELSE 'recovered' END AS status
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY event_day;
-- NEWARK / AA — worst cancellation day (added 2026-12-18)
-- NEWARK / AA: worst cancellation day in the window.
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY cancelled DESC
LIMIT 1;
-- NEWARK / AA — diversion share of disruptions (added 2026-12-18)
-- NEWARK / AA: diversions as a share of disruptions.
SELECT SUM(diverted) AS diverted, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(diverted)
        / NULLIF(SUM(diverted) + SUM(cancelled), 0), 1) AS diversion_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA';
-- CROWDSTRIKE / DL — daily measured arrivals (added 2026-12-18)
-- CROWDSTRIKE / DL: measured arrivals by day.
SELECT event_day, measured, late, measured - late AS on_time_arrivals
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY event_day;
-- NOTAM / DL — daily excess cancellations (added 2026-12-18)
-- NOTAM / DL: excess cancellations by day vs control rate.
SELECT event_day, scheduled, cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY event_day;
-- NEWARK / DL — operations summary (added 2026-12-18)
-- NEWARK / DL: operations summary for the window.
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL';
-- NOTAM / DL — operations summary (added 2026-12-18)
-- NOTAM / DL: operations summary for the window.
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL';
-- NEWARK / AA — daily measured arrivals (added 2026-12-18)
-- NEWARK / AA: measured arrivals by day.
SELECT event_day, measured, late, measured - late AS on_time_arrivals
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY event_day;
-- NOTAM / DL — worst cancellation day (added 2026-12-18)
-- NOTAM / DL: worst cancellation day in the window.
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY cancelled DESC
LIMIT 1;
-- CROWDSTRIKE / AA — daily late arrival share (added 2026-12-18)
-- CROWDSTRIKE / AA: late arrival share by day.
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;
-- NOTAM / AA — daily late arrival share (added 2026-12-18)
-- NOTAM / AA: late arrival share by day.
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY event_day;
-- CROWDSTRIKE / DL — cumulative excess cancellations (added 2026-12-18)
-- CROWDSTRIKE / DL: cumulative excess cancellations.
SELECT event_day,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        OVER (ORDER BY event_day)) AS cumulative_excess
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY event_day;
-- CROWDSTRIKE / AA — daily control baseline (added 2026-12-18)
-- CROWDSTRIKE / AA: same-weekday control baseline by day.
SELECT event_day, control_scheduled, control_cancelled,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;
-- CROWDSTRIKE / AA — cancel share of window (added 2026-12-18)
-- CROWDSTRIKE / AA: each day's share of window cancellations.
SELECT event_day, cancelled,
  ROUND(100.0 * cancelled / SUM(cancelled) OVER (), 1) AS share_of_window_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;
-- CROWDSTRIKE / DL — cancel rate vs control (added 2026-12-18)
-- CROWDSTRIKE / DL: window cancel rate vs control rate.
SELECT SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct,
  ROUND(100.0 * SUM(control_cancelled)
        / SUM(control_scheduled), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL';
-- NEWARK / DL — daily control baseline (added 2026-12-19)
-- NEWARK / DL: same-weekday control baseline by day.
SELECT event_day, control_scheduled, control_cancelled,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY event_day;
-- NEWARK / AA — first day vs rest of window (added 2026-12-19)
-- NEWARK / AA: first window day vs the rest.
SELECT CASE WHEN event_day = (SELECT MIN(event_day) FROM HISTORICAL_DAILY
              WHERE event_id = 'NEWARK' AND carrier = 'AA')
            THEN 'first day' ELSE 'rest of window' END AS period,
  SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
GROUP BY period;
-- NOTAM / AA — recovery check vs control rate (added 2026-12-19)
-- NOTAM / AA: days still above the control cancel rate.
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct,
  CASE WHEN cancelled * 1.0 / NULLIF(scheduled, 0)
            > control_cancelled * 1.0 / NULLIF(control_scheduled, 0)
       THEN 'above control' ELSE 'recovered' END AS status
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY event_day;
-- NEWARK / AA — daily schedule size (added 2026-12-19)
-- NEWARK / AA: schedule size by day (pre-cancels shrink it).
SELECT event_day, scheduled, control_scheduled,
  scheduled - control_scheduled AS schedule_delta_vs_control
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY event_day;
-- NOTAM / AA — daily measured arrivals (added 2026-12-19)
-- NOTAM / AA: measured arrivals by day.
SELECT event_day, measured, late, measured - late AS on_time_arrivals
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY event_day;
-- NEWARK / DL — cancel share of window (added 2026-12-19)
-- NEWARK / DL: each day's share of window cancellations.
SELECT event_day, cancelled,
  ROUND(100.0 * cancelled / SUM(cancelled) OVER (), 1) AS share_of_window_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY event_day;
-- NEWARK / AA — total disruptions (added 2026-12-19)
-- NEWARK / AA: total disruptions in the window.
SELECT SUM(cancelled) + SUM(diverted) + SUM(late) AS total_disruptions,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA';
-- NOTAM / DL — last day vs rest of window (added 2026-12-19)
-- NOTAM / DL: last window day vs the rest (recovery tail).
SELECT CASE WHEN event_day = (SELECT MAX(event_day) FROM HISTORICAL_DAILY
              WHERE event_id = 'NOTAM' AND carrier = 'DL')
            THEN 'last day' ELSE 'rest of window' END AS period,
  SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
GROUP BY period;
-- NEWARK / DL — daily schedule size (added 2026-12-19)
-- NEWARK / DL: schedule size by day (pre-cancels shrink it).
SELECT event_day, scheduled, control_scheduled,
  scheduled - control_scheduled AS schedule_delta_vs_control
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY event_day;
-- CROWDSTRIKE / DL — schedule vs control percent (added 2026-12-19)
-- CROWDSTRIKE / DL: schedule size vs control, percent.
SELECT event_day, scheduled, control_scheduled,
  ROUND(100.0 * scheduled / NULLIF(control_scheduled, 0), 1)
    AS schedule_pct_of_control
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY event_day;
-- CROWDSTRIKE / AA — late arrivals vs cancellations (added 2026-12-19)
-- CROWDSTRIKE / AA: late arrivals vs cancellations by day.
SELECT event_day, cancelled, late,
  ROUND(1.0 * late / NULLIF(cancelled, 0), 1) AS late_per_cancellation
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;
-- NEWARK / DL — daily measured arrivals (added 2026-12-19)
-- NEWARK / DL: measured arrivals by day.
SELECT event_day, measured, late, measured - late AS on_time_arrivals
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY event_day;
-- NOTAM / DL — daily schedule size (added 2026-12-19)
-- NOTAM / DL: schedule size by day (pre-cancels shrink it).
SELECT event_day, scheduled, control_scheduled,
  scheduled - control_scheduled AS schedule_delta_vs_control
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY event_day;
-- CROWDSTRIKE / DL — cancel share of window (added 2026-12-19)
-- CROWDSTRIKE / DL: each day's share of window cancellations.
SELECT event_day, cancelled,
  ROUND(100.0 * cancelled / SUM(cancelled) OVER (), 1) AS share_of_window_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY event_day;
-- CROWDSTRIKE / AA — worst cancellation day (added 2026-12-19)
-- CROWDSTRIKE / AA: worst cancellation day in the window.
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY cancelled DESC
LIMIT 1;
-- NOTAM / AA — excess share of cancellations (added 2026-12-19)
-- NOTAM / AA: excess as a share of all cancellations.
SELECT SUM(cancelled) AS cancelled,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)) AS excess_canc,
  ROUND(100.0 * SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        / NULLIF(SUM(cancelled), 0), 1) AS excess_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA';
-- NEWARK / DL — daily late arrival share (added 2026-12-19)
-- NEWARK / DL: late arrival share by day.
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY event_day;
-- NEWARK / DL — late arrivals vs cancellations (added 2026-12-19)
-- NEWARK / DL: late arrivals vs cancellations by day.
SELECT event_day, cancelled, late,
  ROUND(1.0 * late / NULLIF(cancelled, 0), 1) AS late_per_cancellation
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY event_day;
-- NOTAM / AA — diversion share of disruptions (added 2026-12-19)
-- NOTAM / AA: diversions as a share of disruptions.
SELECT SUM(diverted) AS diverted, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(diverted)
        / NULLIF(SUM(diverted) + SUM(cancelled), 0), 1) AS diversion_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA';
-- NEWARK / AA — last day vs rest of window (added 2026-12-19)
-- NEWARK / AA: last window day vs the rest (recovery tail).
SELECT CASE WHEN event_day = (SELECT MAX(event_day) FROM HISTORICAL_DAILY
              WHERE event_id = 'NEWARK' AND carrier = 'AA')
            THEN 'last day' ELSE 'rest of window' END AS period,
  SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
GROUP BY period;
-- CROWDSTRIKE / DL — peak late arrival day (added 2026-12-19)
-- CROWDSTRIKE / DL: peak late arrival day in the window.
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY late DESC
LIMIT 1;
-- NEWARK / AA — window late arrival share (added 2026-12-19)
-- NEWARK / AA: window late arrival share.
SELECT SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus,
  ROUND(100.0 * SUM(late) / NULLIF(SUM(measured), 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA';
-- NOTAM / AA — operations summary (added 2026-12-19)
-- NOTAM / AA: operations summary for the window.
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA';
-- CROWDSTRIKE / DL — excess share of cancellations (added 2026-12-19)
-- CROWDSTRIKE / DL: excess as a share of all cancellations.
SELECT SUM(cancelled) AS cancelled,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)) AS excess_canc,
  ROUND(100.0 * SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        / NULLIF(SUM(cancelled), 0), 1) AS excess_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL';
-- CROWDSTRIKE / AA — average daily cancellations (added 2026-12-19)
-- CROWDSTRIKE / AA: average daily cancellations vs control.
SELECT ROUND(AVG(cancelled), 1) AS avg_daily_cancelled,
  ROUND(AVG(control_cancelled), 1) AS avg_daily_control_cancelled,
  MAX(cancelled) AS worst_day_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA';
-- NEWARK / AA — cancel share of window (added 2026-12-19)
-- NEWARK / AA: each day's share of window cancellations.
SELECT event_day, cancelled,
  ROUND(100.0 * cancelled / SUM(cancelled) OVER (), 1) AS share_of_window_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY event_day;
-- CROWDSTRIKE / AA — schedule vs control percent (added 2026-12-19)
-- CROWDSTRIKE / AA: schedule size vs control, percent.
SELECT event_day, scheduled, control_scheduled,
  ROUND(100.0 * scheduled / NULLIF(control_scheduled, 0), 1)
    AS schedule_pct_of_control
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;
-- NEWARK / AA — daily diversions (added 2026-12-19)
-- NEWARK / AA: diversions by day.
SELECT event_day, scheduled, diverted,
  ROUND(100.0 * diverted / NULLIF(scheduled, 0), 2) AS diversion_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY event_day;
-- NOTAM / DL — late arrivals vs cancellations (added 2026-12-19)
-- NOTAM / DL: late arrivals vs cancellations by day.
SELECT event_day, cancelled, late,
  ROUND(1.0 * late / NULLIF(cancelled, 0), 1) AS late_per_cancellation
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY event_day;
-- NEWARK / DL — first day vs rest of window (added 2026-12-19)
-- NEWARK / DL: first window day vs the rest.
SELECT CASE WHEN event_day = (SELECT MIN(event_day) FROM HISTORICAL_DAILY
              WHERE event_id = 'NEWARK' AND carrier = 'DL')
            THEN 'first day' ELSE 'rest of window' END AS period,
  SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
GROUP BY period;
-- CROWDSTRIKE / AA — cumulative excess cancellations (added 2026-12-19)
-- CROWDSTRIKE / AA: cumulative excess cancellations.
SELECT event_day,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        OVER (ORDER BY event_day)) AS cumulative_excess
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;
-- NOTAM / DL — schedule vs control percent (added 2026-12-20)
-- NOTAM / DL: schedule size vs control, percent.
SELECT event_day, scheduled, control_scheduled,
  ROUND(100.0 * scheduled / NULLIF(control_scheduled, 0), 1)
    AS schedule_pct_of_control
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY event_day;
-- NOTAM / AA — worst cancellation day (added 2026-12-21)
-- NOTAM / AA: worst cancellation day in the window.
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY cancelled DESC
LIMIT 1;
-- NEWARK / AA — operations summary (added 2026-12-21)
-- NEWARK / AA: operations summary for the window.
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA';
-- NEWARK / DL — worst cancellation day (added 2026-12-21)
-- NEWARK / DL: worst cancellation day in the window.
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY cancelled DESC
LIMIT 1;
-- NOTAM / AA — late arrivals vs cancellations (added 2026-12-21)
-- NOTAM / AA: late arrivals vs cancellations by day.
SELECT event_day, cancelled, late,
  ROUND(1.0 * late / NULLIF(cancelled, 0), 1) AS late_per_cancellation
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY event_day;
-- NEWARK / AA — peak late arrival day (added 2026-12-21)
-- NEWARK / AA: peak late arrival day in the window.
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY late DESC
LIMIT 1;
-- NEWARK / DL — peak late arrival day (added 2026-12-21)
-- NEWARK / DL: peak late arrival day in the window.
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY late DESC
LIMIT 1;
-- CROWDSTRIKE / AA — operations summary (added 2026-12-22)
-- CROWDSTRIKE / AA: operations summary for the window.
SELECT COUNT(*) AS window_days, SUM(scheduled) AS scheduled,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA';
-- NEWARK / DL — excess share of cancellations (added 2026-12-23)
-- NEWARK / DL: excess as a share of all cancellations.
SELECT SUM(cancelled) AS cancelled,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)) AS excess_canc,
  ROUND(100.0 * SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        / NULLIF(SUM(cancelled), 0), 1) AS excess_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL';
-- CROWDSTRIKE / DL — last day vs rest of window (added 2026-12-23)
-- CROWDSTRIKE / DL: last window day vs the rest (recovery tail).
SELECT CASE WHEN event_day = (SELECT MAX(event_day) FROM HISTORICAL_DAILY
              WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL')
            THEN 'last day' ELSE 'rest of window' END AS period,
  SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
GROUP BY period;
-- NEWARK / AA — late arrivals vs cancellations (added 2026-12-24)
-- NEWARK / AA: late arrivals vs cancellations by day.
SELECT event_day, cancelled, late,
  ROUND(1.0 * late / NULLIF(cancelled, 0), 1) AS late_per_cancellation
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY event_day;
-- NOTAM / DL — window late arrival share (added 2026-12-24)
-- NOTAM / DL: window late arrival share.
SELECT SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus,
  ROUND(100.0 * SUM(late) / NULLIF(SUM(measured), 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL';
-- NOTAM / AA — cumulative excess cancellations (added 2026-12-24)
-- NOTAM / AA: cumulative excess cancellations.
SELECT event_day,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        OVER (ORDER BY event_day)) AS cumulative_excess
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY event_day;
-- NOTAM / DL — recovery check vs control rate (added 2026-12-24)
-- NOTAM / DL: days still above the control cancel rate.
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct,
  CASE WHEN cancelled * 1.0 / NULLIF(scheduled, 0)
            > control_cancelled * 1.0 / NULLIF(control_scheduled, 0)
       THEN 'above control' ELSE 'recovered' END AS status
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY event_day;
-- NOTAM / AA — daily diversions (added 2026-12-24)
-- NOTAM / AA: diversions by day.
SELECT event_day, scheduled, diverted,
  ROUND(100.0 * diverted / NULLIF(scheduled, 0), 2) AS diversion_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY event_day;
-- NEWARK / AA — daily late arrival share (added 2026-12-24)
-- NEWARK / AA: late arrival share by day.
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY event_day;
-- CROWDSTRIKE / AA — peak late arrival day (added 2026-12-24)
-- CROWDSTRIKE / AA: peak late arrival day in the window.
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY late DESC
LIMIT 1;
-- CROWDSTRIKE / DL — average daily cancellations (added 2026-12-25)
-- CROWDSTRIKE / DL: average daily cancellations vs control.
SELECT ROUND(AVG(cancelled), 1) AS avg_daily_cancelled,
  ROUND(AVG(control_cancelled), 1) AS avg_daily_control_cancelled,
  MAX(cancelled) AS worst_day_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL';
-- CROWDSTRIKE / DL — total disruptions (added 2026-12-25)
-- CROWDSTRIKE / DL: total disruptions in the window.
SELECT SUM(cancelled) + SUM(diverted) + SUM(late) AS total_disruptions,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL';
-- CROWDSTRIKE / AA — last day vs rest of window (added 2026-12-25)
-- CROWDSTRIKE / AA: last window day vs the rest (recovery tail).
SELECT CASE WHEN event_day = (SELECT MAX(event_day) FROM HISTORICAL_DAILY
              WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA')
            THEN 'last day' ELSE 'rest of window' END AS period,
  SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
GROUP BY period;
-- CROWDSTRIKE / AA — excess share of cancellations (added 2026-12-25)
-- CROWDSTRIKE / AA: excess as a share of all cancellations.
SELECT SUM(cancelled) AS cancelled,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)) AS excess_canc,
  ROUND(100.0 * SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        / NULLIF(SUM(cancelled), 0), 1) AS excess_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA';
-- NOTAM / DL — average daily cancellations (added 2026-12-25)
-- NOTAM / DL: average daily cancellations vs control.
SELECT ROUND(AVG(cancelled), 1) AS avg_daily_cancelled,
  ROUND(AVG(control_cancelled), 1) AS avg_daily_control_cancelled,
  MAX(cancelled) AS worst_day_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL';
-- NOTAM / AA — first day vs rest of window (added 2026-12-25)
-- NOTAM / AA: first window day vs the rest.
SELECT CASE WHEN event_day = (SELECT MIN(event_day) FROM HISTORICAL_DAILY
              WHERE event_id = 'NOTAM' AND carrier = 'AA')
            THEN 'first day' ELSE 'rest of window' END AS period,
  SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
GROUP BY period;
-- NOTAM / DL — daily control baseline (added 2026-12-25)
-- NOTAM / DL: same-weekday control baseline by day.
SELECT event_day, control_scheduled, control_cancelled,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY event_day;
-- NOTAM / DL — first day vs rest of window (added 2026-12-25)
-- NOTAM / DL: first window day vs the rest.
SELECT CASE WHEN event_day = (SELECT MIN(event_day) FROM HISTORICAL_DAILY
              WHERE event_id = 'NOTAM' AND carrier = 'DL')
            THEN 'first day' ELSE 'rest of window' END AS period,
  SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
GROUP BY period;
-- CROWDSTRIKE / AA — total disruptions (added 2026-12-25)
-- CROWDSTRIKE / AA: total disruptions in the window.
SELECT SUM(cancelled) + SUM(diverted) + SUM(late) AS total_disruptions,
  SUM(cancelled) AS cancelled, SUM(diverted) AS diverted,
  SUM(late) AS late_15min_plus
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA';
-- NOTAM / AA — daily excess cancellations (added 2026-12-25)
-- NOTAM / AA: excess cancellations by day vs control rate.
SELECT event_day, scheduled, cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY event_day;
-- CROWDSTRIKE / AA — daily excess cancellations (added 2026-12-25)
-- CROWDSTRIKE / AA: excess cancellations by day vs control rate.
SELECT event_day, scheduled, cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;
-- CROWDSTRIKE / DL — daily schedule size (added 2026-12-26)
-- CROWDSTRIKE / DL: schedule size by day (pre-cancels shrink it).
SELECT event_day, scheduled, control_scheduled,
  scheduled - control_scheduled AS schedule_delta_vs_control
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY event_day;
-- CROWDSTRIKE / AA — diversion share of disruptions (added 2026-12-26)
-- CROWDSTRIKE / AA: diversions as a share of disruptions.
SELECT SUM(diverted) AS diverted, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(diverted)
        / NULLIF(SUM(diverted) + SUM(cancelled), 0), 1) AS diversion_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA';
-- CROWDSTRIKE / AA — recovery check vs control rate (added 2026-12-26)
-- CROWDSTRIKE / AA: days still above the control cancel rate.
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct,
  CASE WHEN cancelled * 1.0 / NULLIF(scheduled, 0)
            > control_cancelled * 1.0 / NULLIF(control_scheduled, 0)
       THEN 'above control' ELSE 'recovered' END AS status
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;
-- NOTAM / AA — diversions vs late arrivals (added 2026-12-26)
-- NOTAM / AA: diversions vs late arrivals by day.
SELECT event_day, diverted, late,
  diverted + late AS disrupted_arrivals
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY event_day;
-- NEWARK / DL — recovery check vs control rate (added 2026-12-26)
-- NEWARK / DL: days still above the control cancel rate.
SELECT event_day,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct,
  ROUND(100.0 * control_cancelled
        / NULLIF(control_scheduled, 0), 1) AS control_rate_pct,
  CASE WHEN cancelled * 1.0 / NULLIF(scheduled, 0)
            > control_cancelled * 1.0 / NULLIF(control_scheduled, 0)
       THEN 'above control' ELSE 'recovered' END AS status
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY event_day;
-- CROWDSTRIKE / DL — daily cancel rate (added 2026-12-26)
-- CROWDSTRIKE / DL: cancel rate by day.
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY event_day;
-- NOTAM / AA — last day vs rest of window (added 2026-12-26)
-- NOTAM / AA: last window day vs the rest (recovery tail).
SELECT CASE WHEN event_day = (SELECT MAX(event_day) FROM HISTORICAL_DAILY
              WHERE event_id = 'NOTAM' AND carrier = 'AA')
            THEN 'last day' ELSE 'rest of window' END AS period,
  SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
GROUP BY period;
-- NOTAM / AA — average daily cancellations (added 2026-12-26)
-- NOTAM / AA: average daily cancellations vs control.
SELECT ROUND(AVG(cancelled), 1) AS avg_daily_cancelled,
  ROUND(AVG(control_cancelled), 1) AS avg_daily_control_cancelled,
  MAX(cancelled) AS worst_day_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA';
-- CROWDSTRIKE / AA — diversions vs late arrivals (added 2026-12-26)
-- CROWDSTRIKE / AA: diversions vs late arrivals by day.
SELECT event_day, diverted, late,
  diverted + late AS disrupted_arrivals
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;
-- NEWARK / AA — daily cancel rate (added 2026-12-26)
-- NEWARK / AA: cancel rate by day.
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY event_day;
-- CROWDSTRIKE / AA — daily cancel rate (added 2026-12-26)
-- CROWDSTRIKE / AA: cancel rate by day.
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;
-- NOTAM / DL — cancel share of window (added 2026-12-27)
-- NOTAM / DL: each day's share of window cancellations.
SELECT event_day, cancelled,
  ROUND(100.0 * cancelled / SUM(cancelled) OVER (), 1) AS share_of_window_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY event_day;
-- NEWARK / DL — cancel rate vs control (added 2026-12-27)
-- NEWARK / DL: window cancel rate vs control rate.
SELECT SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct,
  ROUND(100.0 * SUM(control_cancelled)
        / SUM(control_scheduled), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL';
-- NOTAM / DL — cumulative excess cancellations (added 2026-12-27)
-- NOTAM / DL: cumulative excess cancellations.
SELECT event_day,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        OVER (ORDER BY event_day)) AS cumulative_excess
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY event_day;
-- NOTAM / AA — daily schedule size (added 2026-12-27)
-- NOTAM / AA: schedule size by day (pre-cancels shrink it).
SELECT event_day, scheduled, control_scheduled,
  scheduled - control_scheduled AS schedule_delta_vs_control
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY event_day;
-- CROWDSTRIKE / AA — cancel rate vs control (added 2026-12-27)
-- CROWDSTRIKE / AA: window cancel rate vs control rate.
SELECT SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct,
  ROUND(100.0 * SUM(control_cancelled)
        / SUM(control_scheduled), 1) AS control_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA';
-- NEWARK / AA — schedule vs control percent (added 2026-12-28)
-- NEWARK / AA: schedule size vs control, percent.
SELECT event_day, scheduled, control_scheduled,
  ROUND(100.0 * scheduled / NULLIF(control_scheduled, 0), 1)
    AS schedule_pct_of_control
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA'
ORDER BY event_day;
-- NOTAM / DL — diversion share of disruptions (added 2026-12-28)
-- NOTAM / DL: diversions as a share of disruptions.
SELECT SUM(diverted) AS diverted, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(diverted)
        / NULLIF(SUM(diverted) + SUM(cancelled), 0), 1) AS diversion_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL';
-- NEWARK / AA — excess share of cancellations (added 2026-12-28)
-- NEWARK / AA: excess as a share of all cancellations.
SELECT SUM(cancelled) AS cancelled,
  ROUND(SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)) AS excess_canc,
  ROUND(100.0 * SUM(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled)
        / NULLIF(SUM(cancelled), 0), 1) AS excess_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA';
-- NOTAM / DL — peak late arrival day (added 2026-12-28)
-- NOTAM / DL: peak late arrival day in the window.
SELECT event_day, measured, late,
  ROUND(100.0 * late / NULLIF(measured, 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY late DESC
LIMIT 1;
-- NEWARK / DL — diversions vs late arrivals (added 2026-12-28)
-- NEWARK / DL: diversions vs late arrivals by day.
SELECT event_day, diverted, late,
  diverted + late AS disrupted_arrivals
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY event_day;
-- NEWARK / DL — schedule vs control percent (added 2026-12-28)
-- NEWARK / DL: schedule size vs control, percent.
SELECT event_day, scheduled, control_scheduled,
  ROUND(100.0 * scheduled / NULLIF(control_scheduled, 0), 1)
    AS schedule_pct_of_control
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY event_day;
-- NEWARK / AA — average daily cancellations (added 2026-12-29)
-- NEWARK / AA: average daily cancellations vs control.
SELECT ROUND(AVG(cancelled), 1) AS avg_daily_cancelled,
  ROUND(AVG(control_cancelled), 1) AS avg_daily_control_cancelled,
  MAX(cancelled) AS worst_day_cancelled
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'AA';
-- NEWARK / DL — daily cancel rate (added 2026-12-29)
-- NEWARK / DL: cancel rate by day.
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NEWARK' AND carrier = 'DL'
ORDER BY event_day;
-- NOTAM / DL — diversions vs late arrivals (added 2026-12-29)
-- NOTAM / DL: diversions vs late arrivals by day.
SELECT event_day, diverted, late,
  diverted + late AS disrupted_arrivals
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY event_day;
-- NOTAM / AA — schedule vs control percent (added 2026-12-30)
-- NOTAM / AA: schedule size vs control, percent.
SELECT event_day, scheduled, control_scheduled,
  ROUND(100.0 * scheduled / NULLIF(control_scheduled, 0), 1)
    AS schedule_pct_of_control
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA'
ORDER BY event_day;
-- NOTAM / AA — window late arrival share (added 2026-12-31)
-- NOTAM / AA: window late arrival share.
SELECT SUM(measured) AS measured_arrivals, SUM(late) AS late_15min_plus,
  ROUND(100.0 * SUM(late) / NULLIF(SUM(measured), 0), 1) AS late_share_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'AA';
-- CROWDSTRIKE / AA — daily schedule size (added 2026-12-31)
-- CROWDSTRIKE / AA: schedule size by day (pre-cancels shrink it).
SELECT event_day, scheduled, control_scheduled,
  scheduled - control_scheduled AS schedule_delta_vs_control
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
ORDER BY event_day;
-- NOTAM / DL — daily cancel rate (added 2027-01-01)
-- NOTAM / DL: cancel rate by day.
SELECT event_day, scheduled, cancelled,
  ROUND(100.0 * cancelled / NULLIF(scheduled, 0), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'NOTAM' AND carrier = 'DL'
ORDER BY event_day;
-- CROWDSTRIKE / DL — daily excess cancellations (added 2027-01-01)
-- CROWDSTRIKE / DL: excess cancellations by day vs control rate.
SELECT event_day, scheduled, cancelled,
  ROUND(cancelled - (control_cancelled * 1.0
        / NULLIF(control_scheduled, 0)) * scheduled) AS excess_canc
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'DL'
ORDER BY event_day;
-- CROWDSTRIKE / AA — first day vs rest of window (added 2027-01-01)
-- CROWDSTRIKE / AA: first window day vs the rest.
SELECT CASE WHEN event_day = (SELECT MIN(event_day) FROM HISTORICAL_DAILY
              WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA')
            THEN 'first day' ELSE 'rest of window' END AS period,
  SUM(scheduled) AS scheduled, SUM(cancelled) AS cancelled,
  ROUND(100.0 * SUM(cancelled) / SUM(scheduled), 1) AS cancel_rate_pct
FROM HISTORICAL_DAILY
WHERE event_id = 'CROWDSTRIKE' AND carrier = 'AA'
GROUP BY period;
