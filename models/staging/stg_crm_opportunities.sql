with source as (
  select * from {{ ref('crm_opportunities') }}
)
select
  opportunity_id,
  account_id,
  stage,
  cast(amount_usd as double) as amount_usd,
  cast(created_at as timestamp) as created_at,
  cast(close_date as date) as close_date,
  cast(is_won as int) as is_won,
  cast(is_lost as int) as is_lost
from source
