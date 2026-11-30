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
    {{ format_numeric_columns ('tt.tripDistance', 5, 2)}}          as tripDistance,
    {{ format_numeric_columns ('tt.fareAmount', 5, 2)}}            as fareAmount,
    {{ format_numeric_columns ('tt.extra', 5, 2)}}                 as extra,
    {{ format_numeric_columns ('tt.mtaTax', 5, 2)}}                as mtaTax,
    {{ format_numeric_columns ('tt.tipAmount', 5, 2)}}             as tipAmount,
    {{ format_numeric_columns ('tt.tollsAmount', 5, 2)}}           as tollsAmount,
    {{ format_numeric_columns ('tt.improvementSurcharge', 5, 2)}}  as improvementSurcharge,
    {{ format_numeric_columns ('tt.totalAmount', 5, 2)}}           as totalAmount,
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