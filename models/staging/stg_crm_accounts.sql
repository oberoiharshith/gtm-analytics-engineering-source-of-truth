with source as (
  select * from {{ ref('crm_accounts') }}
)
select
  account_id,
  account_name,
  segment,
  country,
  cast(created_at as timestamp) as created_at,
  cast(contracted_seats as int) as contracted_seats,
  cast(current_mrr_usd as double) as current_mrr_usd,
  cast(is_churned as int) as is_churned
from source
