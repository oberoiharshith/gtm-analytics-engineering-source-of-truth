with source as (
  select * from {{ ref('billing_invoices') }}
)
select
  invoice_id,
  account_id,
  cast(invoice_date as date) as invoice_date,
  cast(amount_usd as double) as amount_usd,
  status
from source
