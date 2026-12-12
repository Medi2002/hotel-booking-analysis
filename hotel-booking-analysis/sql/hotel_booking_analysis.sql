select *
from hotel_bookings_clean; 

#How many bookings does each hotel receive?
select hotel, count(*) as total_booking,
round(
        count(*) * 100.0 / sum(count(*)) over(),
        2
    ) as booking_percentage
from hotel_bookings_clean
group by hotel;


#How do booking volumes change across months and years?
select arrival_date_month,arrival_date_year,count(*) as total_booking
from hotel_bookings_clean
group by arrival_date_month,arrival_date_year
order by arrival_date_year,
    str_to_date(arrival_date_month, '%M');


#3	What is the cancellation rate for each hotel?
select hotel,count(*) as total_bookings,
sum(is_canceled) as canceled_bookings,
round(avg(is_canceled)*100,2) as cancellation_rate
from hotel_bookings_clean
group by hotel
order by cancellation_rate desc;

#Which customer types generate the most bookings?
select customer_type,count(*) as total_bookings,
 round(
        count(*) * 100.0 / sum(count(*)) over(),
        2
    ) as booking_percentage
from hotel_bookings_clean
group by customer_type
order by total_bookings desc;


#Which 10 countries generate the most bookings?
select country,count(*) as total_bookings,
     round(
        count(*) * 100.0 / sum(count(*)) over(),
        2
    ) as booking_percentage
from hotel_bookings_clean
where country is not null
group by country
order by total_bookings desc
limit 10;


#Which market segments contribute the most bookings?
select  market_segment,count(*) as total_booking,
     round(
        count(*) * 100.0 / sum(count(*)) over(),
        2
    ) as booking_percentage
from hotel_bookings_clean
group by market_segment
order by total_booking desc;

#How does lead time differ between canceled and non-canceled bookings?
select is_canceled,
round(avg(lead_time) , 2) as  average_lead_time,
round(max(lead_time) , 2) as maximum_lead_time,
round(min(lead_time) , 2) as minimum_lead_time
from hotel_bookings_clean
group by is_canceled
order by is_canceled;

#Which deposit types have the highest cancellation rates?
select deposit_type,count(*) as total_booking,
sum(
    case
        when is_canceled=1 then 1 else 0
	end
) as  canceled_bookings,
round(
      sum(
          case
              when is_canceled=1 then 1 else 0
		 end
      ) *100.0/count(*),
      2
) as cancellation_rate
from hotel_bookings_clean
group by deposit_type
order by cancellation_rate desc;



#Do repeat guests have lower cancellation rates than new guests?
select is_repeated_guest,count(*) as  total_bookings,sum(is_canceled) as  canceled_bookings,
round(
        avg(is_canceled)*100,
        2
    ) as cancellation_rate
from hotel_bookings_clean
group by is_repeated_guest;

#Which customer types have the longest average stays?
select customer_type,count(*) as total_bookings ,round(avg(total_nights),2) as average_nights
from hotel_bookings_clean
group by customer_type
order by average_nights desc;


#Which hotel has the highest average ADR?
select hotel, count(*) as total_bookings , round(avg(adr),2) as average_adr,
max(adr) as highest_adr
from hotel_bookings_clean
group by hotel
order by average_adr desc;


#Which months have the highest average ADR?
select arrival_date_month, count(*) as total_bookings,round( avg(adr),2) as average_adr,
round(
        count(*) * 100.0 / sum(count(*)) over(),
        2
    ) as booking_percentage

from hotel_bookings_clean
group by arrival_date_month
order by average_adr desc;

#How frequently are guests assigned a different room type than they reserved?
SELECT
    COUNT(*) AS total_bookings,
    SUM(
        CASE
            WHEN reserved_room_type <> assigned_room_type THEN 1
            ELSE 0
        END
    ) AS different_room_bookings,
    SUM(
        CASE
            WHEN reserved_room_type = assigned_room_type THEN 1
            ELSE 0
        END
    ) AS same_room_bookings,
    ROUND(
        SUM(
            CASE
                WHEN reserved_room_type <> assigned_room_type THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS different_room_percentage
FROM hotel_bookings_clean;



#How do weekday and weekend stays differ between City and Resort Hotels?
select hotel,count(*) as  total_bookings ,
round(avg(stays_in_weekend_nights),2) as avg_weekend_nights,
round(avg(arrival_date_week_number),2) as avg_weekday_nights,
round(avg(total_nights),2) as avg_total_nights
from hotel_bookings_clean
group by hotel
order by avg_total_nights desc;


#Which hotel generates the highest estimated booking value?
select hotel,count(*) as total_bookings,
round(
	   sum(adr * total_nights), 2
        
    ) as total_estimated_value,
round(
      avg(adr * total_nights), 2
) as average_booking_value
from hotel_bookings_clean
group by hotel
order by  total_estimated_value desc;


#What are the top 5 countries by booking volume for each hotel?


with country_booking as(
    select hotel,country,count(*) as total_booking
    from hotel_bookings_clean
    where country is not null
    group by hotel,country
),

ranked_countries as(
    select hotel,country,total_booking,dense_rank() over(
        partition by hotel
        order by total_booking desc
    )as country_rank
from country_booking
    
)

select hotel,country,total_booking,country_rank
from ranked_countries
where country_rank <= 5
order by hotel, country_rank;

#How does cancellation rate change across different lead-time groups?

with lead_time_groups as(
   select 
       case
            when lead_time <= 7 then '0-7 days'
		    when lead_time <= 30 then '8-30 days'
            when lead_time <= 30 then '31-90 days'
            when lead_time <= 30 then '91-180 days'
            when lead_time <= 30 then '181-365 days'
            else '365+ days'
		end as lead_time_group,
        is_canceled
    from hotel_bookings_clean
)

select  lead_time_group,
    count(*)as total_bookings,
   sum(is_canceled)as canceled_bookings,
   round(avg(is_canceled) * 100, 2) AS cancellation_rate
from lead_time_groups
group by lead_time_group
order by
      case lead_time_group
		when '0-7 days' then 1
       when '8-30 days' then 2
       when '31-90 days' then 3
       when '91-180 days' then 4
       when'181-365 days' then 5
       when '365+ days' then 6
   end;


#Which months have the highest cancellation rates, and how do they compare with the previous month?

with monthly_cancellations as (
   select
        arrival_date_year,
        arrival_date_month,
       month(
            STR_TO_DATE(arrival_date_month, '%M')
        ) as month_number,
        count(*) as total_bookings,
        sum(is_canceled) as canceled_bookings,
       round(avg(is_canceled) * 100, 2) as cancellation_rate
    from hotel_bookings_clean
    group by
        arrival_date_year,
        arrival_date_month
),

monthly_comparison as (
    select
        arrival_date_year,
        arrival_date_month,
        total_bookings,
        canceled_bookings,
        cancellation_rate,
       lag(cancellation_rate) over (
            order by arrival_date_year, month_number
        ) as previous_month_rate
    from monthly_cancellations
)

select
    arrival_date_year,
    arrival_date_month,
    total_bookings,
    canceled_bookings,
    cancellation_rate,
    previous_month_rate,
    round(
        cancellation_rate - previous_month_rate,
        2
    ) as rate_difference
from monthly_comparison
order by arrival_date_year, 
    month(STR_TO_DATE(arrival_date_month, '%M'));





