{{ config(materialized='table') }}

SELECT
    PATIENT_ID,
    PATIENT_NAME,
    GENDER,
    DATE_OF_BIRTH,
    CITY
FROM {{ ref('stg_patients') }}