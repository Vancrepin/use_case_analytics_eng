
  
  create view "analytics_eng"."main"."dim_customer__dbt_tmp" as (
    select
  cast(client_id   as integer) as client_id,
  cast(client_name as varchar) as client_name,
  cast(email       as varchar) as email
from "analytics_eng"."main"."stg_clients"
  );
