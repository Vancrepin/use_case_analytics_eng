
  
  create view "analytics_eng"."main"."dim_country__dbt_tmp" as (
    select
  cast(country_code as varchar) as country_code,
  cast(country_name as varchar) as country_name
from "analytics_eng"."main"."stg_pays"
  );
