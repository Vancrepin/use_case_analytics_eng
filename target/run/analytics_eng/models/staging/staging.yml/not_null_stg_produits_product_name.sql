
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select product_name
from "analytics_eng"."main"."stg_produits"
where product_name is null



  
  
      
    ) dbt_internal_test