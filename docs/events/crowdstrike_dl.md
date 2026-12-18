# CrowdStrike outage (Jul 2024) — Delta (DL)

Date: 2026-12-18

Delta cancelled 5,783 flights in the CROWDSTRIKE window
(5,676 excess vs its same-weekday control rate), out of
24,523 scheduled. Queries for this slice:
sql/crowdstrike_dl_deep_dive.sql and the shared
sql/analysis_queries.sql; summary module:
src/analysis/crowdstrike_dl_summary.py.

Source: study-data.js (BTS-derived aggregates vs same-weekday
controls).
