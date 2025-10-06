
  
  create view "analytics_eng"."main"."stg_clients__dbt_tmp" as (
    with base as (
  select
    cast(id_client as varchar)      as client_id,
    nullif(trim(nom_client), '')    as raw_name,
    lower(nullif(trim(email), ''))  as email
  from "analytics_eng"."main_RAW"."clients"
),

-- on exclut l'ID 120 (cas anormal signalé)
filtered as (
  select *
  from base
  where client_id <> '120'
),

-- on tente de reconstruire un nom depuis l'email si besoin (avant le @),
-- puis on remplace . et _ par des espaces pour plus de lisibilité
name_from_email as (
  select
    client_id,
    raw_name,
    email,
    case
      when email is not null and instr(email, '@') > 1
        then regexp_extract(email, '(^[^@]+)', 1)
      else null
    end as email_userpart
  from filtered
),

enriched as (
  select
    client_id,
    -- ordre de priorité : nom fourni > userpart d’email nettoyée > 'Inconnu'
    coalesce(
      raw_name,
      replace(replace(email_userpart, '.', ' '), '_', ' '),
      'Inconnu'
    ) as client_name,
    email
  from name_from_email
),

dedup as (
  select *,
         row_number() over(partition by client_id order by client_name desc) as rn
  from enriched
)

select client_id, client_name, email
from dedup
where rn = 1
  );
