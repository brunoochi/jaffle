with raw_customers as (
    select * from {{ source('jaffle_shop', 'raw_customers') }}
),

final as (
    select 
        string_field_0 as cust_id,
        string_field_1 as cust_name
    from raw_customers
)

select * from final