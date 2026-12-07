{{ config(materialized='view') }}

WITH source_data AS (
    SELECT * FROM {{ source('raw', 'taxi_zones') }}
)

SELECT
    LocationID AS location_id,
    Brough AS borough,
    Zone AS zone_name,
    service_zone
FROM source_data