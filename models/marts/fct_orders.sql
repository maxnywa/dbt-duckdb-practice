with orders as (
    select
        *
    from {{ ref('stg_orders') }}
),

payments as (
    select
        order_id,
        sum(amount_usd) as amount_usd
    from {{ ref('stg_payments') }}
    group by order_id
)

select
    o.*,
    coalesce(p.amount_usd, 0) as amount_usd
from orders o
left join payments p using (order_id)