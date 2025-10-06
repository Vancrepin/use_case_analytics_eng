
  
  create view "analytics_eng"."main"."stg_produits__dbt_tmp" as (
    with base as (
  select
    cast(id_produit as varchar)                         as product_id,
    /* On garde simple pour DuckDB : trim + fallback si vide */
    coalesce(nullif(trim(nom_produit), ''), 'Inconnu')  as product_name,
    coalesce(nullif(trim(categorie), ''), 'Inconnu')    as category
  from "analytics_eng"."main_RAW"."produits"
),
dedup as (
  select *,
         row_number() over(partition by product_id order by product_name) as rn
  from base
)
select *
from dedup
where rn = 1
  );
