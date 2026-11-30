with 

source as (

    select * from {{ source('nyc_taxi', 'rate_codes') }}

),

renamed as (

    select
        rate_code as rateCode,
        description

    from source

),

transformed as (

    select  *
    from renamed
)

select * from transformed