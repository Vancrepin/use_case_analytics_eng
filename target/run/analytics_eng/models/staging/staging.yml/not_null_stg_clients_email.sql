
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select email
from "analytics_eng"."main"."stg_clients"
where email is null



  
  
      
    ) dbt_internal_test