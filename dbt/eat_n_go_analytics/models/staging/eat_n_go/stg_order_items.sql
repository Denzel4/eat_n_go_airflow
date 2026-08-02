with source as (

    select * from {{ source('eat_n_go_raw', 'order_items') }}

),

renamed as (

    select
        cast(order_id as string) as order_id,
        cast(product_id as string) as product_id,
        cast(product_name as string) as product_name,
        lower(cast(category as string)) as category,
        cast(qty as int64) as quantity,
        cast(unit_price_ngn as numeric) as unit_price_ngn,
        cast(line_total_ngn as numeric) as line_total_ngn

    from source

)

select * from renamed