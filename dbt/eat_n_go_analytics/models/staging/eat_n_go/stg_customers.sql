with source as (

    select * from {{ source('eat_n_go_raw', 'customers') }}

),

renamed as (

    select
        cast(customer_id as string) as customer_id,
        cast(signup_date as date) as signup_date,
        cast(city as string) as city,
        cast(phone as string) as phone,
        safe_cast(is_business as boolean) as is_business

    from source

)

select * from renamed