with CTE as(
    select to_timestamp(started_at) as started_at,
    DATE(to_timestamp(started_at)) as date_started_at,
    HOUR(to_timestamp(started_at)) as hour_started_at,
    case when DAYNAME (to_timestamp(started_at)) in ('sat','sun')
    then 'weekend'
    else 'businessday' end
    as day_type,
    case when Month(to_timestamp(started_at)) in (12,1,2) then 'winter'
    when Month(to_timestamp(started_at)) in (3,4,5) then 'spring'
    when Month(to_timestamp(started_at)) in (6,7,8) then 'summer'
    else 'autumn'
    end as station_of_year

    from {{ source('demo', 'bike') }}
    where started_at!='started_at'
)

select * from CTE