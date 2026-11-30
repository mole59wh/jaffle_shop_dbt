with taxi_trips as (

    select *
    from {{ ref('stg_nyc_taxi__taxi_trips') }}

),

vendors as (

    select *
    from {{ ref('stg_nyc_taxi__vendors') }}

),

taxi_zones as (

    select *
    from {{ ref('stg_nyc_taxi__taxi_zones') }}

),

trip_types as (

    select *
    from {{ ref('stg_nyc_taxi__trip_types') }}

),

rate_codes as (

    select *
    from {{ ref('stg_nyc_taxi__rate_codes') }}

),

payment_types as (

    select *
    from {{ ref('stg_nyc_taxi__payment_types') }}

)

select 
    v.name                       as vendorName,
    tt.pickupDatetime,
    tt.dropoffDatetime,
    tt.StoreAndForwardFlag,
    rc.description               as rate,
    putz.zone                    as pickupZone,
    putz.borough                 as pickupBorough,
    dotz.zone                    as dropoffZone,
    dotz.borough                 as dropoffBorough,
    tt.passengerCount,
    tt.tripDistance,
    tt.fareAmount,
    tt.extra,
    tt.mtaTax,
    tt.tipAmount,
    tt.tollsAmount,
    tt.improvementSurcharge,
    tt.totalAmount,
    pt.description               as paymentType,
    tty.description              as tripType

from taxi_trips as tt 

inner join vendors as v 
on tt.vendorId = v.vendorId

inner join taxi_zones as putz
on tt.pickupLocationId = putz.locationId

inner join taxi_zones as dotz
on tt.dropoffLocationId = dotz.locationId

inner join trip_types as tty 
on tt.tripType = tty.tripType

inner join rate_codes as rc 
on tt.rateCode = rc.rateCode

inner join payment_types as pt 
on tt.paymentType = pt.paymentType