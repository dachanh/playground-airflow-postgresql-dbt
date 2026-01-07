select
  order_id,
  customer_id,
  cast(order_date as date) as order_date,
  status,
  cast(total_amount as numeric(12, 2)) as total_amount
from {{ ref('orders') }}
