with src_listings
as (select * from AIRBNB.RAW.RAW_LISTINGS)
select 
ID as listing_id,
LISTING_URL,
NAME as listing_name,
ROOM_TYPE,
MINIMUM_NIGHTS,
HOST_ID,
PRICE as listing_price,
CREATED_AT,
UPDATED_AT
from
src_listings)