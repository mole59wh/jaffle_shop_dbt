with 

source as (

    select * from {{ source('nyc_taxi', 'taxi_zones') }}

),

renamed as (

    select
        locationid as locationId,
        borough,
        zone,
        service_zone as serviceZone

    from source

),

transformed as (

    select *
    from renamed

)

select * from transformed