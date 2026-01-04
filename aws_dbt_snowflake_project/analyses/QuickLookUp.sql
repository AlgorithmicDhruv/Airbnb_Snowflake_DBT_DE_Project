{# select * from {{ ref('bronze_listings') }} #}

{# {% set hostID = 150 %}

SELECT 
    * FROM {{ ref('bronze_listings') }}
WHERE HOST_ID = {{hostID}} #}

{# select * from {{ ref('bronze_listings') }}
WHERE PROPERTY_TYPE LIKE '%House%' #}


{# IF_ELSE #}

{# {% set flag = 2 %}

SELECT * FROM {{ ref('bronze_bookings') }}

{% if flag == 1 %}
WHERE Nights_booked = 1

{% else %}
WHERE Nights_booked > 1

{% endif %} #}


{# FOR LOOP #}
{# {% set cols = ['NIGHTS_BOOKED','BOOKING_ID','BOOKING_STATUS'] %}

SELECT 

{% for col in cols %}
    {{ col }}
    {% if not loop.last %} , {% endif%}
{% endfor %}

FROM {{ ref('bronze_bookings') }} #}


{# Macro usecase #}
{# SELECT 
    BOOKING_ID,
    LISTING_ID,
    BOOKING_DATE,
    {{ get_rounded_product('NIGHTS_BOOKED', 'BOOKING_AMOUNT',2) }} AS TOTAL_REVENUE
FROM 
    {{ ref('bronze_bookings') }} #}

{# {% set response_rules = {
    95: 'VERY GOOD',
    80: 'GOOD',
    60: 'FAIR'
} %}

SELECT 
    HOST_ID,
    REPLACE(HOST_NAME, ' ', '_') AS HOST_NAME,
    RESPONSE_RATE,
    {{ classify_metric('RESPONSE_RATE', response_rules) }} AS RESPONSE_RATE_QUALITY,
    CREATED_AT
FROM 
    {{ ref('bronze_hosts') }} #}

{# select * from {{ ref('obt') }}  #}

{# select * from {{ ref('silver_bookings') }}  #}


{# select * from {{ ref('silver_bookings') }} 

 BOOKING_ID,
        BOOKING_DATE,
        BOOKING_STATUS,
        CREATED_AT

kept
Fact table: [TOTAL_REVENUE,SERVICE_FEE,CLEANING_FEE] #}

{# select * from {{ ref('silver_listings') }} 

 LISTING_ID,
 HOST_ID,
        PROPERTY_TYPE,
        ROOM_TYPE,
        CITY,
        COUNTRY,
        PRICE_CATEGORY,
        LISTING_CREATED_AT

kept
Fact table: [TOTAL_REVENUE,SERVICE_FEE,CLEANING_FEE]  + [ACCOMMODATES,BEDROOMS,PRICE_PER_NIGHTS] #}

{# select * from {{ ref('silver_hosts') }} 

HOST_ID,
        HOST_NAME,
        HOST_SINCE,
        IS_SUPERHOST,
        RESPONSE_RATE_QUALITY,
        HOST_CREATED_AT

kept
Fact table: [TOTAL_REVENUE,SERVICE_FEE,CLEANING_FEE]  + [ACCOMMODATES,BEDROOMS,PRICE_PER_NIGHTS] + [RESPONSE_RATE] #}


SELECT * FROM  {{ source('staging', 'bookings') }}
