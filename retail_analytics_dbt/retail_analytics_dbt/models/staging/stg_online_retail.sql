with src as (
  select * from {{ source('raw', 'online_retail') }}
),

typed as (
  select
    cast("InvoiceNo" as varchar)       as invoice_no,
    cast("StockCode" as varchar)       as stock_code,
    cast("Description" as varchar)     as description,
    cast("Quantity" as integer)        as quantity,
    cast("InvoiceDate" as timestamp)   as invoice_ts,
    cast("UnitPrice" as double)        as unit_price,
    cast("CustomerID" as bigint)       as customer_id,
    cast("Country" as varchar)         as country
  from src
)

select
  *,
  -- Helpful derived fields for analytics:
  date_trunc('day', invoice_ts) as invoice_date,
  (quantity * unit_price)       as line_revenue,

  -- Common heuristic in this dataset:
  -- cancellations often appear as negative quantities and/or invoice_no starting with 'C'
  case
    when quantity < 0 then true
    when invoice_no like 'C%' then true
    when (quantity * unit_price) < 0 then true
    else false
  end as is_cancellation
from typed
where invoice_no is not null
  and stock_code is not null