# FAA NOTAM outage (Jan 2023) — American (AA)

Date: 2026-12-18

American cancelled 218 flights in the NOTAM window
(126 excess vs its same-weekday control rate), out of
9,416 scheduled. Queries for this slice:
sql/notam_aa_deep_dive.sql and the shared
sql/analysis_queries.sql; summary module:
src/analysis/notam_aa_summary.py.

Source: study-data.js (BTS-derived aggregates vs same-weekday
controls).
