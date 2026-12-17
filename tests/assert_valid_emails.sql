-- test for learning purposes
{{ config(enabled=false) }}

select
    customer_id,
    email
from {{ ref('stg_customers') }}
where email is null
   or email not like '%@%.%'
   or email like '% %'