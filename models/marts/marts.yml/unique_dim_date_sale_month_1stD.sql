
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    sale_month_1stD as unique_field,
    count(*) as n_records

from "analytics_eng"."main"."dim_date"
where sale_month_1stD is not null
group by sale_month_1stD
having count(*) > 1



  
  
      
    ) dbt_internal_test