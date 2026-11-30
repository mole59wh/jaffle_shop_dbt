with source as (

    select *
      from {{ source('src', 'payment_types') }}
),

renamed as (

    select 
           payment_code as paymentCode
           , description
      from source
),

transformed as (

    select 
            *
      from renamed

),

select * from transformed
