"""The Cost of Airline Outages - Streamlit demo.

Run guide (from the repo root):
    pip install -r demo/requirements.txt
    streamlit run demo/app.py

Pages live in demo/pages/*.py. Each page module exposes TITLE (str) and
render(ctx), where ctx is the study data parsed from study-data.js
(history, scenarios, outages). Pages are discovered at runtime, so
adding a page is just adding a file.

History figures come from BTS reporting-carrier records matched against
same-weekday control days (see the Snowflake SQL in
airline_outages_load_and_analysis.sql). The December 3 Delta case is a
modeled scenario with synthetic amounts and seat assumptions - the Cost
Model page says so wherever those numbers appear.
"""

import json
from pathlib import Path
import importlib.util

import streamlit as st

ROOT = Path(__file__).resolve().parents[1]
PAGES_DIR = Path(__file__).resolve().parent / "pages"


@st.cache_data
def load_data():
    """Parse study-data.js (window.study = {...};) into a dict."""
    text = (ROOT / "study-data.js").read_text()
    payload = text.split("=", 1)[1].strip().rstrip(";")
    return json.loads(payload)


def discover_pages():
    """Find demo/pages/*.py modules and return [(TITLE, render), ...]."""
    pages = []
    for path in sorted(PAGES_DIR.glob("*.py")):
        if path.name.startswith("_"):
            continue
        spec = importlib.util.spec_from_file_location(path.stem, path)
        module = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(module)
        pages.append((module.TITLE, module.render))
    return pages


def main():
    st.set_page_config(page_title="The Cost of Airline Outages", layout="wide")
    st.sidebar.title("The Cost of Airline Outages")
    st.sidebar.caption(
        "American vs Delta, 2023-2026. BTS records vs same-weekday "
        "controls; the December 3 case is a modeled scenario."
    )
    ctx = load_data()
    pages = discover_pages()
    titles = [title for title, _ in pages]
    choice = st.sidebar.selectbox("Page", titles)
    render = dict(pages)[choice]
    render(ctx)


if __name__ == "__main__":
    main()
