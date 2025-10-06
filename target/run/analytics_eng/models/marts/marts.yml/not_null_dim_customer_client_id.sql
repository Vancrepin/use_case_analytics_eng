
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select client_id
from "analytics_eng"."main"."dim_customer"
where client_id is null



  
  
      
    ) dbt_internal_test