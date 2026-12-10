select
    customer_unique_id,
    min(order_purchase_timestamp) as first_order_at,
    count(distinct order_id) as orders,
    count(distinct order_id) > 1 as is_repeat_customer
from {{ ref('fct_order_items') }}
where order_status not in ('canceled', 'unavailable')
group by customer_unique_id