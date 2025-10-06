
  
  create view "analytics_eng"."main"."fct_sales__dbt_tmp" as (
    select
  cast(sale_id     as integer)              as sale_id,
  cast(sale_date   as date)                 as sale_date,
  cast(sale_month_1stD  as date)            as sale_month_1stD,
  cast(product_id  as integer)              as product_id,
  cast(client_id   as integer)              as client_id,
  cast(country_code as varchar)             as country_code,
  cast(qty         as integer)              as qty,
  cast(unit_price  as decimal(18,2))        as unit_price,
  cast(line_amount as decimal(18,2))        as line_amount
from "analytics_eng"."main"."int_enriched"
  );
