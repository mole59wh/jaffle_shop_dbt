with 

source as (

    select * from {{ source('nyc_taxi', 'taxi_trips') }}

),

renamed as (

    select
        vendorid               as vendor_Id,
        lpep_pickup_datetime   as pickupDatetime,
        lpep_dropoff_datetime  as dropoffDatetime,
        store_and_fwd_flag     as StoreAndForwardFlag,
        ratecodeid             as rateCode,
        pulocationid           as pickupLocationId,
        dolocationid           as dropoffLocationId,
        passenger_count        as passengerCount,
        trip_distance          as tripDistance,
        fare_amount            as fareAmount,
        extra                  as extra,
        mta_tax                as mtaTax,
        tip_amount             as tipAmount,
        tolls_amount           as tollsAmount,
        improvement_surcharge  as improvementSurcharge,
        total_amount           as totalAmount,
        payment_type           as paymentType,
        trip_type              as tripType

    from source

),

transformed as (

    select *
    from renamed

)

select * from transformed