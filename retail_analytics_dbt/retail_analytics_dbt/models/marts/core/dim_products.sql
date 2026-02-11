select
  stock_code as product_id,
  any_value(description) as product_name
from {{ ref('stg_online_retail') }}
where stock_code is not null
group by 1