{{config(materialized='view')}}
SELECT
    PATIENT_ID,
    PATIENT_NAME,
    UPPER(GENDER) AS GENDER,
    DATE_OF_BIRTH,
    CITY
FROM {{ source('healthcare', 'PATIENTS_RAW') }}