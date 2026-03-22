select * from nyc_data;
---Top Areas
SELECT "neighbourhood group", avg(price) as avg_price,
Count(*) as total_listing 
from nyc_data 
group by "neighbourhood group"
order by avg_price desc;
---Room availbality
SELECT "room type",
AVG("availability 365") As avg_days_available,
COUNT(*) as total_listing
from nyc_data
group by "room type"
order by avg_days_available desc;
--Famous areas by reviews
Select neighbourhood,sum("number of reviews") as total_review,
Avg(price) as AVG_PRICE
from nyc_data
group by neighbourhood
order by total_review desc
limit 10;
