select

    order_year,

    order_week,

    store_name,

    store_city,

    channel,

    count(*) as orders,

    sum(total_amount_ngn) as revenue,

    avg(total_amount_ngn) as average_order_value,

    sum(discount_ngn) as discounts,

    avg(cast(is_delivered_within_sla as int64)) as sla_percentage,

    avg(delay_minutes) as average_delay_minutes,

    countif(is_promo_order) as promo_orders,

    safe_divide(
        countif(is_promo_order),
        count(*)
    ) as promo_order_percentage

from {{ ref('fct_orders') }}

group by 1,2,3,4,5