with customers as (
    select *
    from {{ ref('stg_customers') }}
),
order_stats as (
    select
        customer_id,
        min(ordered_at) as first_order_date,
        max(ordered_at) as most_recent_order_date,
        count(*) as number_of_orders,
        sum(amount_usd) as lifetime_value
    from {{ ref('fct_orders') }}
    group by customer_id
)

select
    c.*,
    o.first_order_date,
    o.most_recent_order_date,
    coalesce(o.number_of_orders, 0) as number_of_orders,
    coalesce(o.lifetime_value, 0) as lifetime_value
from customers c
left join order_stats o
    on c.customer_id = o.customer_id