
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    date_month as unique_field,
    count(*) as n_records

from "analytics_eng"."main"."dim_date"
where date_month is not null
group by date_month
having count(*) > 1



  
  
      
    ) dbt_internal_test