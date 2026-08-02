select

    store_name,

    store_city,

    avg(actual_delivery_minutes) as average_delivery,

    avg(delay_minutes) as average_delay,

    avg(cast(is_delivered_within_sla as int64)) as sla_percentage,

    countif(not is_delivered_within_sla) as late_orders

from {{ ref('fct_orders') }}

group by 1,2