with items as (

    select *
    from {{ ref('stg_order_items') }}

),

products as (

    select *
    from {{ ref('stg_products') }}

)

select

    i.order_id,

    i.product_id,

    p.product_name,

    p.category,

    p.base_price_ngn,

    i.quantity,

    i.unit_price_ngn,

    i.line_total_ngn,

    safe_divide(

        i.unit_price_ngn,

        p.base_price_ngn

    ) as selling_price_ratio

from items i

left join products p

using(product_id)