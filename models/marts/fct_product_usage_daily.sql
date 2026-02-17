with spine as (
  {{ date_spine("'2025-10-01'", "current_date") }}
),
acct as (
  select account_id from {{ ref('dim_account') }}
),
events as (
  select
    cast(e.event_ts as date) as date_day,
    u.account_id,
    e.event_type
  from {{ ref('stg_events') }} e
  join {{ ref('stg_users') }} u using (user_id)
),
agg as (
  select
    date_day,
    account_id,
    count(*) as events_total,
    count(*) filter (where event_type = 'login') as logins,
    count(*) filter (where event_type = 'project_created') as projects_created,
    count(*) filter (where event_type = 'deploy') as deploys,
    count(*) filter (where event_type = 'integration_connected') as integrations_connected,
    count(*) filter (where event_type = 'invite_sent') as invites_sent,
    count(*) filter (where event_type = 'error') as errors
  from events
  group by 1,2
)
select
  s.date_day,
  a.account_id,
  coalesce(agg.events_total,0) as events_total,
  coalesce(agg.logins,0) as logins,
  coalesce(agg.projects_created,0) as projects_created,
  coalesce(agg.deploys,0) as deploys,
  coalesce(agg.integrations_connected,0) as integrations_connected,
  coalesce(agg.invites_sent,0) as invites_sent,
  coalesce(agg.errors,0) as errors
from spine s
cross join acct a
left join agg
  on agg.date_day = s.date_day
 and agg.account_id = a.account_id
