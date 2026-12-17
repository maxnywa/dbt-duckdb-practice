with source as (
    select
        *
    from {{ source('raw', 'raw_orders') }}
)

select
    id as order_id,
    user_id as customer_id,
    cast(order_date as timestamp) as ordered_at,
    lower(status) as status
from source