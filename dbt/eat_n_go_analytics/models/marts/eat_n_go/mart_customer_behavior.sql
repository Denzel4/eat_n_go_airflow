select

    customer_city,

    is_business,

    count(*) as customers,

    avg(total_orders) as average_orders,

    avg(lifetime_revenue) as average_customer_value,

    avg(average_order_value) as average_order_value,

    avg(cast(is_repeat_customer as int64)) as repeat_rate

from {{ ref('int_customer_metrics') }}

group by 1,2