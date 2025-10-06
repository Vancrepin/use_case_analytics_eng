
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select sale_date
from "analytics_eng"."main"."stg_sales"
where sale_date is null



  
  
      
    ) dbt_internal_test