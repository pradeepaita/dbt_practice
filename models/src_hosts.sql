with 

source as (

    select * from {{ source('airbnb_raw', 'RAW_HOSTS') }}

),

renamed as (

    select
        id,
        name,
        is_superhost,
        created_at,
        updated_at

    from source

)

select * from renamed