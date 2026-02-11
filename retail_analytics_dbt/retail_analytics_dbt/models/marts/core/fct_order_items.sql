select
  -- Grain: one row per invoice + product + timestamp (close enough for this dataset)
  invoice_no,
  invoice_ts,
  invoice_date,
  customer_id,
  stock_code as product_id,
  quantity,
  unit_price,
  line_revenue,
  is_cancellation
from {{ ref('stg_online_retail') }}
