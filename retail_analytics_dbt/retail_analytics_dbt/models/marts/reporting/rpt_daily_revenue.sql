select
  invoice_date,
  sum(case when is_cancellation then 0 else line_revenue end) as gross_revenue,
  count(distinct invoice_no) as orders,
  count(*) as line_items
from {{ ref('fct_order_items') }}
group by 1
order by 1
