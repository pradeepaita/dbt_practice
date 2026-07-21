select

LISTING_ID,
DATE as listing_date,
REVIEWER_NAME,
COMMENTS,
SENTIMENT
from {{ source('airbnb_raw', 'RAW_REVIEWS') }}