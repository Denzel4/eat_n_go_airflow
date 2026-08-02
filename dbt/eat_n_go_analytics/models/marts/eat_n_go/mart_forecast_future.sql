select

    store_id,

    store_name,

    order_year,

    order_week,

    count(*) as weekly_orders,

    sum(total_amount_ngn) as weekly_revenue

from {{ ref('fct_orders') }}

group by 1,2,3,4