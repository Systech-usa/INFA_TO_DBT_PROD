SELECT
    PROVIDER_ID,
    PROVIDER_NAME,
    SPECIALIZATION,
    CITY
FROM {{ ref('stg_providers') }}