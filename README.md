# GTM Analytics Engineering Source-of-Truth POC (dbt + DuckDB)


This is a small, runnable POC that mirrors the job description:
- Clean staging + reliable gold models (source of truth for GTM metrics)
- CRM + usage + billing modeled together
- Tests for quality + relationships
- A simple automation script that produces CRM enrichment / lead tiers
- An example "rep view" query for Sales/CS prioritization

## What you need to install
- Python 3.10+
- dbt-core + duckdb adapter

### Quick install (recommended)
```bash
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

## Run it
```bash
# 1) load seeds (CSV -> DuckDB)
dbt seed

# 2) build models + run tests
dbt build

# 3) optional: generate docs site
dbt docs generate

# 4) create a CRM enrichment export
python scripts/enrich_crm.py --db-path lovable_gtm_poc.duckdb --out outputs/enriched_leads.csv
```

## Where to look
- `models/staging/*` : cleaned source tables
- `models/marts/*`   : dim/facts for GTM
- `models/marts/metrics.yml` : metric definitions
- `analysis/rep_view.sql` : example rep-facing query
- `docs/quality_report.md` and `docs/executive_one_pager.md`

## ## Notes on productionizing on a warehouse (Snowflake / BigQuery / Databricks)
If this were wired to real systems (Snowflake/BigQuery/Databricks), the same model layout applies:
- swap the adapter/profile
- replace seeds with sources + ingestion tables
- add freshness checks and alerting
- add a contract test for event payloads and versioned schemas
