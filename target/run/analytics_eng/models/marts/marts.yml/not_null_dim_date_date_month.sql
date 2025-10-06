
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select date_month
from "analytics_eng"."main"."dim_date"
where date_month is null



  
  
      
    ) dbt_internal_test