select *
from {{ ref('fct_revenue_monthly') }}
where invoiced_amount_usd < 0
