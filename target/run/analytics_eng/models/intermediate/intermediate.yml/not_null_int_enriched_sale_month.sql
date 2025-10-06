
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select sale_month
from "analytics_eng"."main"."int_enriched"
where sale_month is null



  
  
      
    ) dbt_internal_test