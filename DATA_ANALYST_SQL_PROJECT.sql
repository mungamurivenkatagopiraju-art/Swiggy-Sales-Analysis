SELECT * FROM swiggy_db.swiggy_data;


use swiggy_db;

show columns from swiggy_data;

alter table swiggy_data
rename column `ï»¿State` to State;

ALTER TABLE swiggy_data
RENAME COLUMN `ï»¿State` TO State;


select year(`order date`) from swiggy_data;

select * from swiggy_data;

select date_format(`order date`,"%Y") from swiggy_data;

select * from swiggy_data;


-- Data Validation and Cleaning

-- check null values

select 
sum(case when 'ï»¿State' is null then 1 else 0 end) "null ï»¿State",
sum(case when 'city' is null then 1 else 0 end) "null city",
sum(case when 'order date' is null then 1 else 0 end)  "null order date",
sum(case when `restaurant name` is null then 1 else 0 end)  "null restaurant",
sum(case when 'location' is null then 1 else 0 end)  "null location",
sum(case when 'category' is null then 1 else 0 end)  "category null",
sum(case when 'dish name' is null then 1 else 0 end)  "null `dish name`",
sum(case when 'PRICE' is null then 1 else 0 end)  "null price",
sum(case when 'rating' is null then 1 else 0 end)  "null rating",
sum(case when 'rating count' is null then 1 else 0 end)  "null rating count"
from swiggy_data;

-- Blank or Empty Strings

select * from swiggy_data
where "i»State" ='' or "city" ='' or 'location' ='' or

"restaurant" ='' or "dish" ='' or 'category' ='';

-- Duplicate Detection
select * from swiggy_data;

select state , city, `order date`,`restaurant name`, location, Category, `dish name`, `price (inr)`
, Rating,`rating count` ,count(*) from swiggy_data
group by state , city, `order date`,`restaurant name`, location, Category, `dish name`, `price (inr)`
, Rating,`rating count`
having count(*)>1;

-- Delete Duplication

with cte as(
select *
,row_number() over (PARTITION BY state , city, `order date`,`restaurant name`, 
location, Category, `dish name`, `price (inr)`
, Rating,`rating count` order by (select null))rn 
from swiggy_data)
select *from cte 
where rn>1;

-- CREATING SCHEMA
-- DIMENSION TABLES

-- DATE TABLE

CREATE TABLE dim_date(date_id int
auto_increment primary key,
full_date date,year int, month int,Quater int, day int,
week int);

create table dim_location(location_id int 
auto_increment primary key,
 state varchar(200)
, city varchar(200), location varchar(200));

create table dim_restaurant(restaurant_id int 
auto_increment primary key,
restaurant_Name varchar(200));

create table dim_category(category_id int 
auto_increment primary key,category varchar(100));

create table dim_dish(dish_id 
int auto_increment primary key,
dish_name varchar(100));

-- CREATING FACT TABLE

CREATE TABLE fact_swiggy_orders(order_id int 
auto_increment primary key,
date_id int,
price_inr decimal(10,2),
rating decimal(4,2),
rating_count int,

location_id int,
restaurant_id int,
category_id int,
dish_id int,

foreign key (date_id) references dim_date(date_id),
foreign key (location_id) references dim_location(location_id),
foreign key (restaurant_id) references dim_restaurant(restaurant_id),
foreign key (category_id) references dim_category(category_id),
foreign key (dish_id) references dim_dish(dish_id)
)
;

select * from swiggy_data;

-- INSERT DATA INTO tablespace

INSERT INTO dim_date(full_date,year, 
month,Quater, day,
week)
select distinct
`order date`, year(`order date`),
month(`order date`),
	quarter(`order date`),
    day(`order date`),
    week(`order date`)
    from swiggy_data
    where `order date` is not null;

insert into dim_location(state,city,location)
select distinct state,city,location
from swiggy_data;


insert into dim_restaurant(restaurant_Name)
select distinct `restaurant Name`from swiggy_data;



insert into dim_category(category)
select distinct category from swiggy_data;
insert into dim_dish(dish_name)

select distinct `dish name` from swiggy_data;

insert into fact_swiggy_orders(
date_id,price_inr,rating,rating_count,
location_id,restaurant_id,category_id,dish_id)
select dd.date_id ,
      sd.`price (inr)`,
      sd.rating,
      sd.`rating count`,
      dl.location_id,
      dr.restaurant_id,
      dc.category_id,
      ddish.dish_id
      from 
swiggy_data sd 
join dim_date dd
on sd.`order date`= dd.full_date
join dim_location dl
on sd.state = dl.state and sd.city=dl.city and sd.Location=dl.location
join dim_restaurant dr 
on dr.restaurant_name= sd.`Restaurant Name`
join dim_category dc
on dc.category=sd.category
join dim_dish ddish
on sd.`dish name` = ddish.dish_name;

   ;
select * from swiggy_data;



select * from 
fact_swiggy_orders sd 
join dim_date dd
on sd.date_id= dd.date_id
join dim_location dl
on sd.location_id = dl.location_id
join dim_restaurant dr 
on dr.restaurant_id= sd.restaurant_id
join dim_category dc
on dc.category_id=sd.category_id
join dim_dish ddish
on sd.dish_id = ddish.dish_id;


-- KPI'S
-- Total Orders 

select count(*) from fact_swiggy_orders;

-- Total Revenue (INR Million)

select concat(round(sum(price_inr)/1000000,2),"M")AS Total_Price from fact_swiggy_orders;

-- AVERAGE DISH PRICE

select (select sum(price_inr) from fact_swiggy_orders)/ 
(select count(*) from fact_swiggy_orders);
--   (OR)
select round(AVG(price_inr),2) AVG_DISH_PRICE from fact_swiggy_orders;

-- AVERAGE RATING

SELECT ROUND(AVG(RATING),1) AVG_RATING FROM fact_swiggy_orders;

-- GRANULAR REQUIREMENTS

-- DEEP-Dive  Business Analysis

-- Monthly Order Trends

select year,month,count(*) Total_orders from 
fact_swiggy_orders f join 
dim_date dd on f.date_id=dd.date_id
group by year,month
order by total_orders desc;

-- Monthly Price Trends

select year,month,concat(round(sum(price_inr)/1000000,2),"M") Total_Revenue from 
fact_swiggy_orders f join 
dim_date dd on f.date_id=dd.date_id
group by year,month
order by total_Revenue desc;

-- Quaterly Trend
select Quater,concat(round(sum(price_inr)/1000000,2),"M") Total_Revenue from 
fact_swiggy_orders f join 
dim_date dd on f.date_id=dd.date_id
group by quater
order by total_Revenue desc;

-- Yearly Trends

select dd.year,concat(round(sum(price_inr)/1000000,2),"M") Total_Revenue from 
fact_swiggy_orders f join 
dim_date dd on f.date_id=dd.date_id
group by year
order by total_Revenue desc;

-- Top 10 cities by orders volume

select  
l.city, 
count(*) Total_orders from 
fact_swiggy_orders f join dim_location l
on f.location_id=l.location_id
group by l.city
order by Total_orders desc
limit 10;

-- Bottom 10 cities by orders volume

select  
l.city, 
count(*) Total_orders from 
fact_swiggy_orders f join dim_location l
on f.location_id=l.location_id
group by l.city
order by Total_orders asc
limit 10;

-- Revenue Contribution by States

select State,sum(price_inr) as Total_Revenue from fact_swiggy_orders
f join dim_location l on f.location_id=l.location_id
group by State;

-- Top 10 restaurant by orders

select r.restaurants_name,count(*) Total_orders from fact_swiggy_orders f
join dim_restaurant r on f.restaurant_id = r.restaurant_id
group by r.restaurant_name
order by Total_orders desc 
limit 10;
 -- Top 5 Categories
 
 select c.category,count(*) Total_orders from fact_swiggy_orders f
join dim_category c on f.category_id = c.category_id
group by c.category
order by Total_orders desc 
limit 10;

-- Most ordered dishes

select d.dish_name,count(*) Total_orders from fact_swiggy_orders f
join dim_dish d on f.dish_id = d.dish_id
group by d.dish_name
order by Total_orders desc 
limit 10;

-- Cuisine Performance(order + Rating)

select c.category,count(*) Total_orders, round(avg(f.rating),1) avg_rating from fact_swiggy_orders f
join dim_category c on f.category_id = c.category_id
group by c.category
order by Total_orders desc 
limit 10;

select case
		when price_inr < 100 then "under 100"
        when price_inr between 100 and 199 then "100 - 199"
        when price_inr between 200 and 299 then "200 - 299"
        when price_inr between 300 and 499 then "300 - 499"
        else "500+"
        end  as order_ranges,count(*) Total_orders
        from fact_swiggy_orders
        group by 
        case
		when price_inr < 100 then "under 100"
        when price_inr between 100 and 199 then "100 - 199"
        when price_inr between 200 and 299 then "200 - 299"
        when price_inr between 300 and 499 then "300 - 499"
        else "500+"
        end 
        