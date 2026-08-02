select

    coalesce(promo_code,'No Promo') as promo_code,

    count(*) as orders,

    sum(total_amount_ngn) as revenue,

    avg(total_amount_ngn) as average_order_value,

    avg(discount_ngn) as average_discount,

    avg(items_count) as average_items

from {{ ref('fct_orders') }}

group by 1