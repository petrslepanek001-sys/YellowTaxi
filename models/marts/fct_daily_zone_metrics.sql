{{ config(
    materialized='table',
    engine='MergeTree()',
    order_by='(datum_jizdy, pickup_location_id)'
) }}

with jizdy as (

    select * from {{ ref('stg_nyc_yellow_taxi') }}

),

zony as (

    select * from {{ ref('dim_zones') }}

)

select
    j.datum_jizdy,
    j.pickup_location_id,
    z.borough,
    z.zone_name,
    count() as celkem_jizd,
    round(sum(j.celkem_usd), 2) as celkove_trzby_usd,
    round(avg(j.vzdalenost_mil), 2) as prumerna_vzdalenost_mil,
    round(avg(j.dysko_usd), 2) as prumerne_dysko_usd
from jizdy as j
left join zony as z
    on j.pickup_location_id = z.location_id
group by
    j.datum_jizdy,
    j.pickup_location_id,
    z.borough,
    z.zone_name