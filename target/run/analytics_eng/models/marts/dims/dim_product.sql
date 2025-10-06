
  
  create view "analytics_eng"."main"."dim_product__dbt_tmp" as (
    select
  cast(product_id   as integer) as product_id,
  cast(product_name as varchar) as product_name,
  cast(category     as varchar) as category
from "analytics_eng"."main"."stg_produits"
  );
