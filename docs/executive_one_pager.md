# Executive one-pager: GTM metrics foundation (POC)

## Goal
Create a reliable source of truth that powers Sales + CS metrics, automation, and self-serve reporting from CRM + usage + billing data.

## What you get in this POC
- Clean staging models (`stg_*`)
- Gold models:
  - `dim_account`: account health and usage signals
  - `fct_product_usage_daily`: daily usage by account
  - `fct_sales_pipeline`: pipeline by stage
  - `fct_revenue_monthly`: invoiced and paid revenue
- A “rep view” query: prioritize active accounts with no Closed Won history

## Example outputs you can use immediately
- Account health: healthy / watch / at_risk
- Activation / usage signals (last 28 days)
- Weekly active accounts metric (dbt metric definition)

## Automation demo (Python)
A small script creates a CSV for CRM enrichment:
- lead tier based on usage + integration signals
- recommended next action for Sales/CS
