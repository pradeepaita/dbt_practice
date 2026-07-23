{{
    config(
        materialized ='view', 
        event_time='created_at'
    )
    }}
--event_created : It is a dbt-specific configuration introduced for incremental models

with src_listings
as (
    select * from {{ ref('test') }}
)


 

SELECT 
  listing_id,
  listing_name,
  room_type,
  CASE
    WHEN minimum_nights = 0 THEN 1
    ELSE minimum_nights
  END AS minimum_nights,
  host_id,
  REPLACE(
    listing_price,
    '$'
  ) :: NUMBER(
    10,
    2
  ) AS price,
  created_at,
  updated_at
FROM
  src_listings