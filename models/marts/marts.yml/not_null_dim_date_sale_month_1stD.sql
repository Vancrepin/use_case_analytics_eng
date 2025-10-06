
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select sale_month_1stD
from "analytics_eng"."main"."dim_date"
where sale_month_1stD is null



  
  
      
    ) dbt_internal_test