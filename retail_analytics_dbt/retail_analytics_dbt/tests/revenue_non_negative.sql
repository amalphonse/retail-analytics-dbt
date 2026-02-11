select *
from {{ ref('fct_order_items') }}
where not is_cancellation
  and line_revenue < 0
limit 10
