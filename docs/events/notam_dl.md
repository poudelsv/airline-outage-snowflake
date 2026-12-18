# FAA NOTAM outage (Jan 2023) — Delta (DL)

Date: 2026-12-18

Delta cancelled 108 flights in the NOTAM window
(32 excess vs its same-weekday control rate), out of
9,642 scheduled. Queries for this slice:
sql/notam_dl_deep_dive.sql and the shared
sql/analysis_queries.sql; summary module:
src/analysis/notam_dl_summary.py.

Source: study-data.js (BTS-derived aggregates vs same-weekday
controls).
