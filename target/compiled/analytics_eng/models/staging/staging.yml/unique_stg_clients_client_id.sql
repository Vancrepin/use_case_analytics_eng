
    
    

select
    client_id as unique_field,
    count(*) as n_records

from "analytics_eng"."main"."stg_clients"
where client_id is not null
group by client_id
having count(*) > 1


