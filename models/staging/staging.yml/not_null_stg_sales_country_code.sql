
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select country_code
from "analytics_eng"."main"."stg_sales"
where country_code is null



  
  
      
    ) dbt_internal_test