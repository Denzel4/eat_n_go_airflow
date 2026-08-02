with base as (

    select *

    from {{ ref('int_orders_enriched') }}

)

select

    store_id,

    store_name,

    store_city,

    count(*) as total_orders,

    sum(total_amount_ngn) as revenue,

    avg(total_amount_ngn) as average_order_value,

    avg(actual_delivery_minutes) as average_delivery_minutes,

    avg(cast(is_delivered_within_sla as int64)) as sla_percentage

from base

group by 1,2,3