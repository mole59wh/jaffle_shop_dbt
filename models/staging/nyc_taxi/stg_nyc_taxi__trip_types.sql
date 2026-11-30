with 

source as (

    select * from {{ source('nyc_taxi', 'trip_types') }}

),

renamed as (

    select
        trip_type as tripType,
        description

    from source

),

transformed as (

    select *
    from renamed

)

select * from transformed