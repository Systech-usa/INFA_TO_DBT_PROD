{{config(materialized='view')}}
SELECT
    PROVIDER_ID,
    PROVIDER_NAME,
    SPECIALIZATION,
    CITY
FROM {{ source('healthcare', 'PROVIDERS_RAW') }}