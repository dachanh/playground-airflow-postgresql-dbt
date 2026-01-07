with orders as (
  select * from {{ ref('stg_orders') }}
),
customers as (
  select * from {{ ref('stg_customers') }}
)

select
  date_trunc('month', orders.order_date) as order_month,
  customers.segment,
  sum(orders.total_amount) as monthly_revenue,
  count(*) as order_count
from orders
join customers on orders.customer_id = customers.customer_id
group by 1, 2
