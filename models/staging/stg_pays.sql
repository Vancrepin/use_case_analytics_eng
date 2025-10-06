
  
  create view "analytics_eng"."main"."stg_pays__dbt_tmp" as (
    with base as (
  select
    upper(trim(code_pays))                              as country_code,
    coalesce(nullif(trim(nom_pays), ''), 'Unknown')     as country_name
  from "analytics_eng"."main_RAW"."pays"
),
dedup as (
  select *,
         row_number() over(partition by country_code order by country_name) as rn
  from base
)
select *
from dedup
where rn = 1
  );
