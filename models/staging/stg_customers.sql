with source as (
    select
        *
    from {{ source('raw', 'raw_customers') }}
)

select
    id as customer_id,
    trim(first_name) as first_name,
    trim(last_name) as last_name,
    lower(email) as email,
    cast(signup_date as timestamp) as created_at
from source