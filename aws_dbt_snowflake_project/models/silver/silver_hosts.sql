{{ config(materialized='incremental', unique_key='HOST_ID' ) }}

{% set response_rules = {
    95: 'VERY GOOD',
    80: 'GOOD',
    60: 'FAIR'
} %}

SELECT 
    HOST_ID,
    REPLACE(HOST_NAME, ' ', '_') AS HOST_NAME,
    HOST_SINCE AS HOST_SINCE,
    IS_SUPERHOST AS IS_SUPERHOST,
    RESPONSE_RATE,
    {{ classify_metric('RESPONSE_RATE', response_rules) }} AS RESPONSE_RATE_QUALITY,
    CREATED_AT
FROM 
    {{ ref('bronze_hosts') }}