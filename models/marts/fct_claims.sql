{{ config(materialized='table',
    transient='false',
    incremental_strategy='merge',
    schema='MARTS') }}


SELECT
    C.CLAIM_ID,
    C.PATIENT_ID,
    C.PROVIDER_ID,
    C.CLAIM_DATE,
    C.CLAIM_AMOUNT,
    C.CLAIM_STATUS,
    P.PATIENT_NAME,
    P.CITY AS PATIENT_CITY,
    PR.PROVIDER_NAME,
    PR.SPECIALIZATION AS PROVIDER_SPECIALIZATION
FROM {{ ref('stg_claims') }} C
LEFT JOIN {{ ref('dim_patient') }} P
    ON C.PATIENT_ID = P.PATIENT_ID
LEFT JOIN {{ ref('dim_provider') }} PR
    ON C.PROVIDER_ID = PR.PROVIDER_ID