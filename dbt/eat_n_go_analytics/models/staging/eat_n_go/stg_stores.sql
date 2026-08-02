with source as (

    select * from {{ source('eat_n_go_raw', 'stores') }}

),

renamed as (

    select
        cast(store_id as string) as store_id,
        cast(store_name as string) as store_name,
        cast(city as string) as city,
        cast(opening_hours as string) as opening_hours,
        cast(delivery_sla_minutes as int64) as delivery_sla_minutes

    from source

)

select * from renamed