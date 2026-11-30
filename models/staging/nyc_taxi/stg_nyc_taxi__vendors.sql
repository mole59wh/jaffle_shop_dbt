with 

source as (

    select * from {{ source('nyc_taxi', 'vendors') }}

),

renamed as (

    select
        vendorid as vendorId,
        name,
        location

    from source

),

transformed as (

    select *
    from renamed
)

select * from transformed