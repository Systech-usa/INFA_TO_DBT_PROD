{{ config(materialized = 'view')}}

select
    CLAIM_ID,
    PATIENT_ID,
    PROVIDER_ID,
    CLAIM_AMOUNT,
    lower(CLAIM_STATUS) as CLAIM_STATUS,
    CLAIM_DATE
from {{source('healthcare','CLAIMS_RAW')}}