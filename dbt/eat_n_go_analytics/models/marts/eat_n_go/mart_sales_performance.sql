select

    order_week,

    store_name,

    channel,

    count(*) as total_orders,

    sum(total_amount_ngn) as revenue,

    avg(total_amount_ngn) as average_order_value

from {{ ref('fct_orders') }}

group by 1,2,3