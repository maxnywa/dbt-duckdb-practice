with source as (
    select
        *
    from {{ source('raw', 'raw_payments') }}
)

select
    id as payment_id,
    order_id,
    payment_method,
    {{ cents_to_dollars('amount_cents') }} as amount_usd
from source
