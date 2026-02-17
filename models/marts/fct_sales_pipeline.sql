with opps as (
  select * from {{ ref('stg_crm_opportunities') }}
)
select
  account_id,
  stage,
  count(*) as opp_count,
  sum(amount_usd) as pipeline_amount_usd,
  sum(amount_usd) filter (where is_won=1) as won_amount_usd,
  sum(amount_usd) filter (where is_lost=1) as lost_amount_usd
from opps
group by 1,2
