
  
  create view "analytics_eng"."main"."stg_sales__dbt_tmp" as (
    with base as (
  select
    id_vente,
    /* Parser formats mixtes : ISO puis DD/MM/YYYY */
    coalesce(
      try_cast(date_vente as date),
      strptime(date_vente, '%Y-%m-%d')
    )                                         as sale_date,
    cast(id_client  as varchar)               as client_id,
    cast(id_produit as varchar)               as product_id,
    try_cast(quantite as double)              as qty,
    try_cast(prix_unitaire as double)         as unit_price,
    upper(trim(pays))                         as country_code
  from "analytics_eng"."main_RAW"."sales"
),
filtered as (
  select *
  from base
  where sale_date is not null
    and unit_price is not null
    and qty > 0
    and unit_price >= 0
    and client_id is not null
    and product_id is not null
),
dedup as (
  /* DuckDB n'aime pas toujours "NULLS LAST" -> on l'enlève */
  select *,
         row_number() over(partition by id_vente order by sale_date desc) as rn
  from filtered
)
select
  id_vente                               as sale_id,
  sale_date,
  date_trunc('month', sale_date)         as sale_month_1stD,
  product_id,
  client_id,
  country_code,
  qty,
  unit_price,
  qty * unit_price                       as line_amount
from dedup
where rn = 1
  );
