
    
    

select
    sale_id as unique_field,
    count(*) as n_records

from "analytics_eng"."main"."int_enriched"
where sale_id is not null
group by sale_id
having count(*) > 1


