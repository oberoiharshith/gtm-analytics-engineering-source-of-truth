-- Example "rep experience" query: pick accounts that are active but not yet in CRM as Closed Won
with usage as (
  select
    account_id,
    sum(logins) as logins_14d,
    sum(deploys) as deploys_14d,
    sum(integrations_connected) as integrations_14d
  from {{ ref('fct_product_usage_daily') }}
  where date_day >= (current_date - interval 14 day)
  group by 1
),
won as (
  select distinct account_id
  from {{ ref('stg_crm_opportunities') }}
  where stage = 'Closed Won'
)
select
  d.account_id,
  d.account_name,
  d.segment,
  d.account_health,
  u.logins_14d,
  u.deploys_14d,
  u.integrations_14d
from {{ ref('dim_account') }} d
join usage u using (account_id)
left join won w using (account_id)
where w.account_id is null
order by u.deploys_14d desc, u.logins_14d desc
limit 25
