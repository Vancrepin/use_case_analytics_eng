
    
    

select
    product_id as unique_field,
    count(*) as n_records

from "analytics_eng"."main"."stg_produits"
where product_id is not null
group by product_id
having count(*) > 1


