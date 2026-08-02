with source as (

    select * from {{ source('eat_n_go_raw', 'orders') }}

),

renamed as (

    select
        cast(order_id as string) as order_id,
        cast(order_ts as timestamp) as order_ts,
        cast(date(order_ts) as date) as order_date,
        cast(store_id as string) as store_id,
        cast(customer_id as string) as customer_id,
        lower(cast(channel as string)) as channel,
        lower(cast(payment_method as string)) as payment_method,
        nullif(cast(promo_code as string), '') as promo_code,
        cast(items_count as int64) as items_count,
        cast(qty_total as int64) as total_quantity,
        cast(subtotal_ngn as numeric) as subtotal_ngn,
        cast(discount_ngn as numeric) as discount_ngn,
        cast(tax_ngn as numeric) as tax_ngn,
        cast(delivery_fee_ngn as numeric) as delivery_fee_ngn,
        cast(total_amount_ngn as numeric) as total_amount_ngn,
        cast(promised_delivery_minutes as int64) as promised_delivery_minutes,
        cast(actual_delivery_minutes as int64) as actual_delivery_minutes,
        coalesce(actual_delivery_minutes <= promised_delivery_minutes, false) as is_delivered_on_time

    from source

)

select * from renamed