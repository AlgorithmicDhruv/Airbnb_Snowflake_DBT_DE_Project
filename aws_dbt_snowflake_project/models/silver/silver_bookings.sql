{{
    config(
        materialized='incremental',
        unique_key='BOOKING_ID'
    )
}}


SELECT 
    BOOKING_ID,
    LISTING_ID,
    BOOKING_DATE,
    {{ get_rounded_product('NIGHTS_BOOKED', 'BOOKING_AMOUNT',2) }} AS TOTAL_REVENUE,
    SERVICE_FEE, 
    CLEANING_FEE, 
    BOOKING_STATUS,
    CREATED_AT
FROM 
    {{ ref('bronze_bookings') }}
