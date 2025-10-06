
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select category
from "analytics_eng"."main"."stg_produits"
where category is null



  
  
      
    ) dbt_internal_test