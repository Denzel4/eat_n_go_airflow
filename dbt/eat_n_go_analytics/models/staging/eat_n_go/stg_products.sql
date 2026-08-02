with source as (

    select * from {{ source('eat_n_go_raw', 'products') }}

),

renamed as (

    select
        cast(product_id as string) as product_id,
        cast(product_name as string) as product_name,
        lower(cast(category as string)) as category,
        cast(base_price_ngn as numeric) as base_price_ngn

    from source

)

select * from renamed