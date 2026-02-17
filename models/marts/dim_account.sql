with accounts as (
  select * from {{ ref('stg_crm_accounts') }}
),
usage_28d as (
  select
    u.account_id,
    count(*) filter (where e.event_type = 'login') as logins_28d,
    count(*) filter (where e.event_type in ('project_created','deploy')) as build_actions_28d,
    count(*) filter (where e.event_type = 'integration_connected') as integrations_28d,
    count(*) filter (where e.event_type = 'invite_sent') as invites_28d,
    count(*) as total_events_28d
  from {{ ref('stg_events') }} e
  join {{ ref('stg_users') }} u using (user_id)
  where e.event_ts >= (current_date - interval 28 day)
  group by 1
),
billing as (
  select
    account_id,
    sum(amount_usd) filter (where status='paid') as paid_revenue_120d
  from {{ ref('stg_billing_invoices') }}
  where invoice_date >= (current_date - interval 120 day)
  group by 1
)
select
  a.account_id,
  a.account_name,
  a.segment,
  a.country,
  a.created_at,
  a.contracted_seats,
  a.current_mrr_usd,
  a.is_churned,

  coalesce(u28.logins_28d,0) as logins_28d,
  coalesce(u28.build_actions_28d,0) as build_actions_28d,
  coalesce(u28.integrations_28d,0) as integrations_28d,
  coalesce(u28.invites_28d,0) as invites_28d,
  coalesce(u28.total_events_28d,0) as total_events_28d,
  coalesce(b.paid_revenue_120d,0) as paid_revenue_120d,

  case
    when coalesce(u28.build_actions_28d,0) >= 25 and coalesce(u28.integrations_28d,0) >= 3 then 'healthy'
    when coalesce(u28.logins_28d,0) >= 15 then 'watch'
    else 'at_risk'
  end as account_health
from accounts a
left join usage_28d u28 using (account_id)
left join billing b using (account_id)
