with base as (

    select *

    from {{ ref('int_order_items_enriched') }}

)

select

    product_id,

    product_name,

    category,

    sum(quantity) as units_sold,

    sum(line_total_ngn) as revenue,

    avg(unit_price_ngn) as average_price,

    dense_rank() over(

        order by sum(line_total_ngn) desc

    ) as revenue_rank,

    dense_rank() over(

        order by sum(quantity) desc

    ) as quantity_rank

from base

group by 1,2,3