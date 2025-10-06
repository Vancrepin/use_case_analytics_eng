
    
    

with child as (
    select client_id as from_field
    from "analytics_eng"."main"."fct_sales"
    where client_id is not null
),

parent as (
    select client_id as to_field
    from "analytics_eng"."main"."dim_customer"
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null


