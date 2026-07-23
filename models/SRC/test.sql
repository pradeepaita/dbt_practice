
{{config (alias='SRC_LISTINGS')}}

SELECT
ID as listing_id,
LISTING_URL,
NAME as listing_name,
ROOM_TYPE,
MINIMUM_NIGHTS,
HOST_ID,
PRICE as listing_price,
CREATED_AT,
UPDATED_AT
FROM {{ source('airbnb_raw', 'RAW_LISTINGS') }}


