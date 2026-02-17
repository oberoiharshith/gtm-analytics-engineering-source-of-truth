# Data quality report (GTM foundations POC)

This is the artifact a CS lead, RevOps, and Data would review together.

## What’s in scope
- CRM Accounts, CRM Opportunities
- Users and product events (usage)
- Billing invoices

## Data checks included
- Primary key uniqueness (all core tables)
- Not-null constraints on business-critical columns
- Relationship integrity between:
  - opportunities -> accounts
  - users -> accounts
  - events -> users
  - invoices -> accounts
- Accepted values for:
  - event_type
  - invoice status

## How to run
1) `dbt seed`
2) `dbt build` (runs models + tests)

## Suggested next checks (if this were real data)
- Freshness SLAs (per source)
- Duplicate prevention rules on event ingestion
- Volume anomaly alerts (day-over-day spikes)
- Contract testing for event payloads (json schema)
