
  
  create view "analytics_eng"."main"."int_enriched__dbt_tmp" as (
    

with v as (select * from "analytics_eng"."main"."stg_sales"),
     p as (select * from "analytics_eng"."main"."stg_produits"),
     c as (select * from "analytics_eng"."main"."stg_clients"),
     t as (select * from "analytics_eng"."main"."stg_pays")

select
  v.sale_id,
  v.sale_date,
  v.sale_month_1stD,
  v.product_id,
  p.product_name,
  p.category,
  v.client_id,
  c.client_name,
  c.email,
  v.country_code,
  t.country_name,
  v.qty,
  v.unit_price,
  v.line_amount
from v
left join p on v.product_id   = p.product_id
left join c on v.client_id    = c.client_id
left join t on v.country_code = t.country_code
  );
