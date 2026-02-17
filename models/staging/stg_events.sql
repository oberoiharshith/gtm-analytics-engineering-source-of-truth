with source as (
  select * from {{ ref('events') }}
)
select
  event_id,
  cast(event_ts as timestamp) as event_ts,
  user_id,
  event_type
from source
