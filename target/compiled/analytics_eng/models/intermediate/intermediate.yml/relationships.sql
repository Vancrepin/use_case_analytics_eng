
    
    

with child as (
    select client_id as from_field
    from "analytics_eng"."main"."int_enriched"
    where client_id is not null
),

parent as (
    select client_id as to_field
    from "analytics_eng"."main"."stg_clients"
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null


