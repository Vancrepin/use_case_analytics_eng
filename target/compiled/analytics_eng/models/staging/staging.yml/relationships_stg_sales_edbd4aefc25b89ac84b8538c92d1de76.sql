
    
    

with child as (
    select country_code as from_field
    from "analytics_eng"."main"."stg_sales"
    where country_code is not null
),

parent as (
    select country_code as to_field
    from "analytics_eng"."main"."stg_pays"
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null


