create database roadaccident;
use roadaccident;
select count(*) from road_accident;
select sum(number_of_casualties) as cy_casualities 
from road_accident 
where year(str_to_date(accident_date,'%d-%m-%Y'))='2021';
select number_of_casualties,accident_date from road_accident;
update road_accident set accident_date =str_to_date(accident_date,'%d-%m-%Y');
alter table road_accident modify accident_date date;
-- 1
select sum(number_of_casualties) as cy_casualities 
from road_accident 
where year(accident_date)='2021';
-- 1
-- 2
select count(distinct accident_index) as cy_casualities 
from road_accident 
where year(accident_date)='2021';
-- 2
-- 3
select sum(number_of_casualties) as cy_casualities 
from road_accident 
where year(accident_date)='2021' and accident_severity='Fatal';
-- 3
-- 4
select sum(number_of_casualties) as cy_casualities 
from road_accident 
where year(accident_date)='2021' and accident_severity='Serious';
-- 4
-- 5
select sum(number_of_casualties) as cy_casualities 
from road_accident 
where year(accident_date)='2021' and accident_severity='Slight';
-- 5
-- 6
select cast(sum(number_of_casualties) as decimal)*100/
(select cast(sum(number_of_casualties) as decimal(10,2))

from road_accident ) from road_accident
where accident_severity='Slight';
-- 6
-- 7
select cast(sum(number_of_casualties) as decimal)*100/
(select cast(sum(number_of_casualties) as decimal(10,2))

from road_accident ) from road_accident
where accident_severity='Fatal';
-- 7
-- 8
select case 
when vehicle_type in ('Agricultural vehicle') then 'agriculural'
when vehicle_type in ('Car','Taxi/Private hire car') then 'Cars'
when vehicle_type 
in ('Motorcycle 125cc and under','Motorcycle 50cc and under','Motorcycle over 125cc and up to 500cc','Motorcycle over 500cc') then 'motorcycle'
when vehicle_type in ('Bus or coach(17 or more pass seats)','Minibus(8-16 passenger seats)') then 'bus'
when vehicle_type in ('Goods 7.5 tonnes mgw and over','Goods over 3.5t.and under 7.5t','Van/Goods 3.5 tonnes mgw or under') then 'van'
else 'other'
end as vehicle_group,sum(number_of_casualties) as CY_Casualties
from road_accident
where year(accident_date)='2021'
group by
vehicle_group;
-- 7
-- 8
select monthname(accident_date),sum(number_of_casualties)
from road_accident where year(accident_date)='2021'
group by monthname(accident_date);
-- 8
-- 9
select road_type,sum(number_of_casualties) from road_accident 
where year(accident_date)='2021'
group by road_type;
-- 9
-- 10
select urban_or_rural_area,
sum(number_of_casualties)*100/(select
sum(number_of_casualties) from road_accident) from road_accident
where  year(accident_date)='2021' group by urban_or_rural_area;
-- 10
-- 11
select local_authority,sum(number_of_casualties) as total_casualities
from road_accident
group by local_authority  order by total_casualties desc limit 10;
-- 11