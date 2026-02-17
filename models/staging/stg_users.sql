with source as (
  select * from {{ ref('users') }}
)
select
  user_id,
  account_id,
  cast(created_at as timestamp) as created_at,
  role
from source
