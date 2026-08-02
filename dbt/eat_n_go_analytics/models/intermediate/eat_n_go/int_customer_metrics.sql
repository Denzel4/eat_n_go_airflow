with base as (

    select *

    from {{ ref('int_orders_enriched') }}

)

select

    customer_id,

    any_value(customer_city) as customer_city,

    any_value(is_business) as is_business,

    min(order_date) as first_order_date,

    max(order_date) as last_order_date,

    count(distinct order_id) as total_orders,

    sum(total_amount_ngn) as lifetime_revenue,

    avg(total_amount_ngn) as average_order_value,

    count(distinct order_id) > 1 as is_repeat_customer

from base

group by customer_id