
  
  create view "analytics_eng"."main"."dim_date__dbt_tmp" as (
    with months as (
  select distinct cast(sale_month_1stD as date) as sale_month_1stD
  from "analytics_eng"."main"."int_enriched"
)
select
  sale_month_1stD,
  cast(extract(year  from sale_month_1stD) as integer)  as year,
  cast(extract(month from sale_month_1stD) as integer)  as month_num
from months
  );
