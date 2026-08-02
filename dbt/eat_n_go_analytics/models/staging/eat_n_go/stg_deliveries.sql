with source as (

    select * from {{ source('eat_n_go_raw', 'deliveries') }}

),

renamed as (

    select
        cast(order_id as string) as order_id,
        cast(store_id as string) as store_id,
        cast(order_ts as timestamp) as order_ts,
        cast(promised_delivery_minutes as int64) as promised_delivery_minutes,
        cast(actual_delivery_minutes as int64) as actual_delivery_minutes,
        -- Convert 1/0 integer flag to boolean
        coalesce(cast(delivered_within_sla as int64) = 1, false) as is_delivered_within_sla

    from source

)

select * from renamed