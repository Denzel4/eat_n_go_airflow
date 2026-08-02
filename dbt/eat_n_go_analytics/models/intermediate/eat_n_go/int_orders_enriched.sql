with orders as (

    select *
    from {{ ref('stg_orders') }}

),

customers as (

    select *
    from {{ ref('stg_customers') }}

),

stores as (

    select *
    from {{ ref('stg_stores') }}

),

deliveries as (

    select *
    from {{ ref('stg_deliveries') }}

)

select

    o.order_id,

    o.order_ts,
    o.order_date,

    extract(year from o.order_date) as order_year,
    extract(quarter from o.order_date) as order_quarter,
    extract(month from o.order_date) as order_month,
    extract(week from o.order_date) as order_week,
    extract(dayofweek from o.order_date) as day_of_week,
    format_date('%A', o.order_date) as day_name,
    extract(hour from o.order_ts) as order_hour,

    o.customer_id,

    c.city as customer_city,

    c.signup_date,

    c.is_business,

    o.store_id,

    s.store_name,

    s.city as store_city,

    o.channel,

    o.payment_method,

    o.promo_code,

    o.promo_code is not null as is_promo_order,

    o.items_count,

    o.total_quantity,

    o.subtotal_ngn,

    o.discount_ngn,

    o.tax_ngn,

    o.delivery_fee_ngn,

    o.total_amount_ngn,

    d.promised_delivery_minutes,

    d.actual_delivery_minutes,

    greatest(
        d.actual_delivery_minutes - d.promised_delivery_minutes,
        0
    ) as delay_minutes,

    d.is_delivered_within_sla

from orders o

left join customers c

using(customer_id)

left join stores s

using(store_id)

left join deliveries d

using(order_id)