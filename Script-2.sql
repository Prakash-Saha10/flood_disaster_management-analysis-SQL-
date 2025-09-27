CREATE DATABASE flood_risk_db;
CREATE TABLE urban_pluvial_flood_risk_dataset (
    segment_id VARCHAR(50) PRIMARY KEY,
    city_name VARCHAR(150),
    admin_ward VARCHAR(150),
    latitude NUMERIC(9,6),
    longitude NUMERIC(9,6),
    catchment_id VARCHAR(50),
    elevation_m NUMERIC(8,2),
    dem_source VARCHAR(100),
    land_use VARCHAR(100),
    soil_group VARCHAR(10),
    drainage_density_km_per_km2 NUMERIC(8,2),
    storm_drain_proximity_m NUMERIC(8,2),
    storm_drain_type VARCHAR(50),
    rainfall_source VARCHAR(100),
    historical_rainfall_intensity_mm_hr NUMERIC(8,2),
    return_period_years INT,
    risk_labels VARCHAR(500)  -- Increased size to handle long values
);


--🟩 Beginner-Level (10 Queries)

-- 1. Select all records
SELECT * FROM urban_pluvial_flood_risk_dataset;

-- 2. Display city_name, admin_ward, risk_labels
SELECT city_name, admin_ward, risk_labels FROM urban_pluvial_flood_risk_dataset upfrd ;

-- 3.Find all rows where land_use = 'Residential'.
select  * from urban_pluvial_flood_risk_dataset upfrd 
where upfrd.land_use = 'Residential'


-- 4.List distinct city_name values in the dataset.

select distinct city_name 
from urban_pluvial_flood_risk_dataset upfrd ;

-- 5. Count how many records exist per city_name.
select city_name,count(*) as segment_count
from urban_pluvial_flood_risk_dataset upfrd 
group by city_name 

-- 6. Find the average historical_rainfall_intensity_mm_hr per city.

select city_name ,AVG(historical_rainfall_intensity_mm_hr) as avg_rainfall
from urban_pluvial_flood_risk_dataset upfrd 
group by city_name 



-- 7. Show all segments where elevation_m < 0 (below sea level)
select * from urban_pluvial_flood_risk_dataset upfrd 
where elevation_m<0

-- 8. Order the dataset by storm_drain_proximity_m descending
SELECT * FROM urban_pluvial_flood_risk_dataset upfrd 
ORDER BY storm_drain_proximity_m DESC;


-- 9.Filter rows where soil_group = 'D' and drainage_density_km_per_km2 > 5.

select * from urban_pluvial_flood_risk_dataset upfrd 
where upfrd.soil_group = 'D' and upfrd.drainage_density_km_per_km2 >5


-- 10.Show all rows where risk_labels contains the word ponding_hotspot.

SELECT * FROM urban_pluvial_flood_risk_dataset upfrd 
WHERE risk_labels ILIKE '%ponding_hotspot%';

--🟩 Intermediate-Level (10 Queries)

-- 1. Group by city_name and show total number of segments per land_use
select city_name,land_use, count (*) as total_segments
from urban_pluvial_flood_risk_dataset upfrd 
group by city_name ,land_use;

-- 2.Find the top 5 segments with the highest historical_rainfall_intensity_mm_hr.

select  * from urban_pluvial_flood_risk_dataset upfrd 
order by historical_rainfall_intensity_mm_hr desc 
limit 5;


-- 3.Calculate the average storm_drain_proximity_m for each storm_drain_type.
SELECT storm_drain_type, AVG(storm_drain_proximity_m) AS avg_proximity
FROM urban_pluvial_flood_risk_dataset upfrd 
GROUP BY storm_drain_type;


-- 4.Using a CASE expression, classify historical_rainfall_intensity_mm_hr into ‘Low’, ‘Medium’, ‘High’.

SELECT *,
CASE
    WHEN historical_rainfall_intensity_mm_hr < 20 THEN 'Low'
    WHEN historical_rainfall_intensity_mm_hr BETWEEN 20 AND 50 THEN 'Medium'
    ELSE 'High'
END AS rainfall_category
FROM urban_pluvial_flood_risk_dataset upfrd 


-- 5. Find cities where average drainage_density_km_per_km2 > 7.
select city_name
from urban_pluvial_flood_risk_dataset upfrd 
group by city_name 
having avg (upfrd.drainage_density_km_per_km2 )>7;

-- 6. Use a subquery to list segments where historical_rainfall_intensity_mm_hr > city average.
select *
from urban_pluvial_flood_risk_dataset upfrd 
where upfrd.historical_rainfall_intensity_mm_hr >(

select avg(upfrd.historical_rainfall_intensity_mm_hr)
from urban_pluvial_flood_risk_dataset upfrd 
where city_name=upfrd.city_name
);

-- 7. Identify the soil_group that appears most frequently in each city
select city_name,soil_group,count(*) as freq
from urban_pluvial_flood_risk_dataset upfrd 
group by city_name ,soil_group 
order by city_name ,freq desc;

-- 8. Rank all segments within each city by elevation_m.
select *,
rank()over(partition by city_name order by elevation_m desc) as elevation_rank
from urban_pluvial_flood_risk_dataset upfrd 

-- 9. Show cumulative sum of historical_rainfall_intensity_mm_hr per city ordered by segment_id.
select *,
sum(historical_rainfall_intensity_mm_hr) over (partition by city_name order by segment_id)as total_rainfall 
from urban_pluvial_flood_risk_dataset upfrd 
)

-- 10. Create a view summarizing per city: count of segments, avg elevation, avg storm drain proximity.

CREATE OR REPLACE VIEW city_summary AS
SELECT city_name,
       COUNT(*) AS total_segments,
       AVG(elevation_m) AS avg_elevation,
       AVG(storm_drain_proximity_m) AS avg_storm_drain_proximity
FROM urban_pluvial_flood_risk_dataset upfrd
GROUP BY city_name;

---🟩 Advanced/Analytical-Level (10 Queries)

-- 1.Using a CTE, find per city the segment with the maximum historical_rainfall_intensity_mm_hr.

WITH max_rainfall AS (
    SELECT city_name, MAX(historical_rainfall_intensity_mm_hr) AS max_rain
    FROM urban_pluvial_flood_risk_dataset upfrd 
    GROUP BY city_name
)
SELECT upfrd.*
FROM urban_pluvial_flood_risk_dataset upfrd 
JOIN max_rainfall m
  ON upfrd.city_name = m.city_name
 AND upfrd.historical_rainfall_intensity_mm_hr = m.max_rain;

-- 2.Compute for each land_use the median storm_drain_proximity_m (using window functions or percentile logic).
SELECT land_use,
 PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY storm_drain_proximity_m) AS median_proximity
FROM urban_pluvial_flood_risk_dataset 
GROUP BY land_use;


-- 3. Identify the top 10% of segments (per city) by drainage_density_km_per_km2.

WITH ranked AS (
    SELECT *, NTILE(10) OVER(PARTITION BY city_name ORDER BY drainage_density_km_per_km2 DESC) AS decile
    FROM urban_pluvial_flood_risk_dataset
)
SELECT * FROM ranked WHERE decile = 1;


-- 4. Pivot: Create a pivot (conditional aggregation) showing counts of storm_drain_type per city_name.


SELECT city_name,
       COUNT(*) FILTER (WHERE storm_drain_type='TypeA') AS TypeA_count,
       COUNT(*) FILTER (WHERE storm_drain_type='TypeB') AS TypeB_count,
       COUNT(*) FILTER (WHERE storm_drain_type='Manhole') AS Manhole_count
FROM urban_pluvial_flood_risk_dataset
GROUP BY city_name;


-- 5. Find cities where more than 50% of records have risk_labels like ‘ponding_hotspot’.
select city_name
from urban_pluvial_flood_risk_dataset upfrd 
group by city_name 
having avg((upfrd.risk_labels ilike %'ponding_hotspot'%)::int) >.0.5;


-- 6. Compute the correlation between elevation_m and historical_rainfall_intensity_mm_hr per city (conceptual SQL).
SELECT city_name,
       CORR(elevation_m, historical_rainfall_intensity_mm_hr) AS correlation
FROM urban_pluvial_flood_risk_dataset upfrd 
GROUP BY city_name;


--Categorize segments as “Critical” if historical_rainfall_intensity_mm_hr > 50, soil_group = ‘D’, and storm_drain_proximity_m > 200.

select *,
case 
	when historical_rainfall_intensity_mm_hr > 50
	and soil_group ='D'
	and storm_drain_proximity_m > 200
	then 'Critical'
	else 'Normal'
	end as risk_category
	from urban_pluvial_flood_risk_dataset upfrd 
	
	
	
--Build a ranking of cities based on the average return_period_years descending. 
	
select city_name
  avg(return_period_years) as avg_returned_period,
  rank()over(order by avg(return_period_years)desc) as rank
  from urban_pluvial_flood_risk_dataset upfrd 
  group by city_name
  
--Create a query to find the most vulnerable areas per city using a composite score: (historical_rainfall_intensity_mm_hr * drainage_density_km_per_km2) / elevation_m. 
  
  
  SELECT *,
       (historical_rainfall_intensity_mm_hr * drainage_density_km_per_km2 / NULLIF(elevation_m,0)) AS vulnerability_score
FROM urban_pluvial_flood_risk_dataset upfrd 
ORDER BY vulnerability_score DESC;