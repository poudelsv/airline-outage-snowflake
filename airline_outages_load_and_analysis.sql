-- Run with a project owner role and an existing warehouse selected.
CREATE DATABASE IF NOT EXISTS AIRLINE_OUTAGES;
CREATE SCHEMA IF NOT EXISTS AIRLINE_OUTAGES.STUDY;
USE SCHEMA AIRLINE_OUTAGES.STUDY;

CREATE FILE FORMAT IF NOT EXISTS PROJECT_CSV TYPE = CSV
  SKIP_HEADER = 1 FIELD_OPTIONALLY_ENCLOSED_BY = '"'
  EMPTY_FIELD_AS_NULL = TRUE DATE_FORMAT = 'YYYY-MM-DD';
CREATE STAGE IF NOT EXISTS PROJECT_STAGE FILE_FORMAT = PROJECT_CSV;

CREATE TABLE IF NOT EXISTS BTS_FLIGHTS (
  flight_date DATE, carrier VARCHAR(2), origin VARCHAR(3),
  dest VARCHAR(3), cancelled NUMBER(1,0), diverted NUMBER(1,0),
  arr_del_15 NUMBER(1,0), source_archive VARCHAR, source_row NUMBER
);
CREATE TABLE IF NOT EXISTS OUTAGES (
  event_id VARCHAR, event_date DATE, scope VARCHAR, system_start VARCHAR,
  system_end VARCHAR, documented_interval VARCHAR,
  operational_recovery VARCHAR, cause VARCHAR, source VARCHAR
);
CREATE TABLE IF NOT EXISTS SCENARIOS (
  scenario VARCHAR, downtime_min NUMBER, fixed_usd NUMBER, ops_usd_hr NUMBER,
  pax_hr NUMBER, pax_usd NUMBER, backup_usd_yr NUMBER, eligible_pax NUMBER,
  partner_seats NUMBER, partner_fare NUMBER, partner_handling NUMBER,
  partner_care NUMBER, delta_handling NUMBER, delta_care NUMBER,
  delta_capacity NUMBER, partner_hours NUMBER(8,2), delta_hours NUMBER(8,2)
);

-- Snowsight: Data > Databases > AIRLINE_OUTAGES > STUDY > Stages.
-- Upload the three named files into PROJECT_STAGE.
-- CLI alternative from repo root (uncomment in a Snowflake CLI SQL session):
-- PUT file://data/flights.csv.gz @PROJECT_STAGE AUTO_COMPRESS=FALSE;
-- PUT file://data/outages.csv @PROJECT_STAGE AUTO_COMPRESS=FALSE;
-- PUT file://data/scenarios.csv @PROJECT_STAGE AUTO_COMPRESS=FALSE;
LIST @PROJECT_STAGE;
COPY INTO BTS_FLIGHTS FROM @PROJECT_STAGE
  FILES=('flights.csv.gz') ON_ERROR=ABORT_STATEMENT;
COPY INTO OUTAGES FROM @PROJECT_STAGE
  FILES=('outages.csv') ON_ERROR=ABORT_STATEMENT;
COPY INTO SCENARIOS FROM @PROJECT_STAGE
  FILES=('scenarios.csv') ON_ERROR=ABORT_STATEMENT;

-- Compare counts with data/manifest.json. Duplicates should be zero.
SELECT source_archive, COUNT(*) AS loaded_rows,
       COUNT(*)-COUNT(DISTINCT source_row) AS duplicate_rows,
       MIN(flight_date) AS first_day, MAX(flight_date) AS last_day
FROM BTS_FLIGHTS GROUP BY source_archive ORDER BY first_day;
USE SCHEMA AIRLINE_OUTAGES.STUDY;

-- Match each event/recovery day to the same weekday, +/- 1 or 2 weeks.
-- Include both EWR directions. Avoid the other study days and the May 9
-- failure week / subsequent Newark instability when choosing controls.
CREATE OR REPLACE SECURE VIEW HISTORICAL_DAILY AS
WITH windows(event_id, first_day, last_day) AS (
  SELECT column1, column2::DATE, column3::DATE FROM VALUES
    ('NOTAM','2023-01-11','2023-01-14'),
    ('CROWDSTRIKE','2024-07-19','2024-07-26'),
    ('NEWARK','2025-04-28','2025-05-02')
), dates AS (
  SELECT w.*, DATEADD(day, n.value::INT, w.first_day)::DATE AS event_day
  FROM windows w, LATERAL FLATTEN(INPUT=>ARRAY_GENERATE_RANGE(
       0,DATEDIFF(day,w.first_day,w.last_day)+1)) n
), shifts AS (
  SELECT column1 AS shift_days FROM VALUES (0),(-14),(-7),(7),(14)
), counts AS (
  SELECT d.event_id, d.event_day, f.carrier, s.shift_days,
         COUNT(*) AS scheduled, SUM(cancelled) AS cancelled,
         SUM(diverted) AS diverted, COUNT(arr_del_15) AS measured,
         SUM(COALESCE(arr_del_15,0)) AS late
  FROM dates d CROSS JOIN shifts s JOIN BTS_FLIGHTS f
    ON f.flight_date=DATEADD(day,s.shift_days,d.event_day)
   AND (d.event_id<>'NEWARK' OR 'EWR' IN (f.origin,f.dest))
  WHERE s.shift_days=0 OR (
    f.flight_date NOT BETWEEN d.first_day AND d.last_day
    AND (d.event_id<>'NEWARK' OR f.flight_date<'2025-05-05'))
  GROUP BY 1,2,3,4
)
SELECT a.event_id, a.event_day, a.carrier, a.scheduled, a.cancelled,
       a.diverted, a.measured, a.late, COUNT(b.shift_days) AS control_days,
       SUM(b.scheduled) AS control_scheduled, SUM(b.cancelled) AS control_cancelled,
       SUM(b.diverted) AS control_diverted, SUM(b.measured) AS control_measured,
       SUM(b.late) AS control_late,
       ROUND(100*a.cancelled/NULLIF(a.scheduled,0),2) AS cancel_pct,
       ROUND(100*SUM(b.cancelled)/NULLIF(SUM(b.scheduled),0),2) AS base_cancel_pct,
       ROUND(100*a.late/NULLIF(a.measured,0),2) AS late_pct,
       ROUND(100*SUM(b.late)/NULLIF(SUM(b.measured),0),2) AS base_late_pct
FROM counts a LEFT JOIN counts b
  ON a.event_id=b.event_id AND a.event_day=b.event_day
 AND a.carrier=b.carrier AND b.shift_days<>0
WHERE a.shift_days=0
GROUP BY 1,2,3,4,5,6,7,8;

SELECT *, ROUND(cancel_pct-base_cancel_pct,2) AS excess_cancel_pp,
          ROUND(late_pct-base_late_pct,2) AS excess_late_pp
FROM HISTORICAL_DAILY ORDER BY event_day,carrier;

-- Q1. Model one-time response plus hourly costs that cease at restoration.
-- Passenger service cost is an average incremental expense per affected
-- passenger. Airside cost excludes this cost to avoid double counting.
CREATE OR REPLACE VIEW CASE_COST AS
SELECT s.*, ops_usd_hr + pax_hr*pax_usd AS avoidable_usd_hr,
       ROUND(fixed_usd + downtime_min*(ops_usd_hr+pax_hr*pax_usd)/60,2)
         AS incident_usd
FROM SCENARIOS s;
SELECT scenario, incident_usd, avoidable_usd_hr,
       ROUND(avoidable_usd_hr*LEAST(60,downtime_min)/60,2) AS save_first_hour
FROM CASE_COST ORDER BY downtime_min;

-- Q2. Cap avoided minutes at scenario downtime. Fixed costs are retained.
WITH reductions AS (SELECT column1 AS requested_min FROM VALUES (15),(30),(60)),
savings AS (
  SELECT scenario, requested_min, backup_usd_yr,
         LEAST(requested_min,downtime_min) AS effective_min,
         avoidable_usd_hr * LEAST(requested_min,downtime_min)/60 AS save_event
  FROM CASE_COST CROSS JOIN reductions
)
SELECT scenario, requested_min, effective_min, ROUND(save_event,2) AS save_event,
       CEIL(backup_usd_yr/NULLIF(save_event,0)) AS events_per_year
FROM savings ORDER BY CASE scenario WHEN 'Low' THEN 1 WHEN 'Base' THEN 2 ELSE 3 END,
                      requested_min;

-- Q3. Passenger pool already passes agreement, itinerary and consent checks.
-- Care and displaced-seat opportunity cost apply to each moved traveler.
-- Dollars and hours use a common rebooking decision timestamp.
WITH offers AS (
  SELECT scenario, LEAST(eligible_pax,partner_seats) AS seats,
         partner_fare+partner_handling+partner_care AS partner_usd,
         delta_handling+delta_care+delta_capacity AS keep_usd,
         partner_handling+partner_care AS partner_other,
         partner_hours, delta_hours
  FROM SCENARIOS
), decision AS (
  SELECT *, keep_usd-partner_usd AS net_save,
         delta_hours-partner_hours AS hours_saved,
         keep_usd-partner_other AS fare_ceiling,
         IFF(net_save>0 AND hours_saved>0,seats,0) AS seats_to_move
  FROM offers
)
SELECT scenario, seats, partner_usd, keep_usd, net_save, fare_ceiling,
       partner_hours, delta_hours, hours_saved, seats_to_move,
       seats_to_move*net_save AS total_net_save,
       seats_to_move*hours_saved AS total_passenger_hours
FROM decision ORDER BY seats;

-- Final evidence query: reconcile uploaded records and verify the secure view.
SELECT 'BTS_FLIGHTS' AS object_name, COUNT(*) AS row_count FROM BTS_FLIGHTS
UNION ALL SELECT 'OUTAGES',COUNT(*) FROM OUTAGES
UNION ALL SELECT 'SCENARIOS',COUNT(*) FROM SCENARIOS
UNION ALL SELECT 'HISTORICAL_DAILY',COUNT(*) FROM HISTORICAL_DAILY;
