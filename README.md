# The Cost of Airline Outages

American Airlines vs. Delta Air Lines, 2023–2026. This project pairs BTS reporting-carrier records with sourced incident evidence and a modeled December 3 Delta case.

[Interactive demo](https://poudelsv.github.io/airline-outage-snowflake/)

## Files

- **Report** — the Word submission, with SQL appendices and reflection prompts.
- **Project source ZIP** — organized SQL, curated load files, extraction and demo sources, and Snowflake exports.
- **Demo source** — the HTML, CSS and JavaScript at the repository root.

## Reproduce the study

1. Unpack the source ZIP. The curated flight extract is included. For regeneration, download the four named [BTS monthly archives](https://www.transtats.bts.gov/PREZIP/) in `data/manifest.json` into `data/raw/`. Run `python3 scripts/prepare.py data/raw`.
2. In Snowsight, select a project warehouse and run the setup portion of `sql/01_load.sql` through the table definitions.
3. Upload `data/flights.csv.gz`, `data/outages.csv` and `data/scenarios.csv` to the internal `AIRLINE_OUTAGES.STUDY.PROJECT_STAGE`. Run the remaining load SQL, then `sql/02_analysis.sql` and `sql/04_verify.sql`. Use `sql/03_governance.sql` for the reviewer role example.
4. Run `python3 scripts/build_demo.py` and open `dist/index.html` to preview the static demo.

BTS listed September 2026 as its latest Reporting Carrier release on December 4. The November 2026 incident has timeline evidence. The December 3 case uses synthetic amounts and seat assumptions.
