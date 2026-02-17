with inv as (
  select
    account_id,
    date_trunc('month', invoice_date) as invoice_month,
    amount_usd,
    status
  from {{ ref('stg_billing_invoices') }}
)
select
  account_id,
  invoice_month,
  sum(amount_usd) as invoiced_amount_usd,
  sum(amount_usd) filter (where status='paid') as paid_amount_usd,
  sum(amount_usd) filter (where status='open') as open_amount_usd
from inv
group by 1,2
