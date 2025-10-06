
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select qty
from "analytics_eng"."main"."stg_sales"
where qty is null



  
  
      
    ) dbt_internal_test