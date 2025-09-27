# 🌊 Urban Pluvial Flood Risk – PostgreSQL Database & SQL Queries

This repository contains a PostgreSQL database schema and a complete set of SQL queries (beginner, intermediate, advanced) designed for urban pluvial flood risk analysis.  

The dataset is inspired by real-world urban flood management scenarios and includes geospatial, hydrological, and infrastructure attributes.

---

## 📂 Contents

- **Database & Table Creation**
- **Sample Dataset Columns**
- **SQL Queries**
  - Beginner (10)
  - Intermediate (10)
  - Advanced / Analytical (10)
- **Views & CTE Examples**
- **How to Run**

---

## 🗄️ Database Schema

```sql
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
    risk_labels VARCHAR(500)
);

| Column                                | Description                           |
| ------------------------------------- | ------------------------------------- |
| `segment_id`                          | Unique ID of the segment              |
| `city_name`                           | City name                             |
| `admin_ward`                          | Administrative ward or sector         |
| `latitude`, `longitude`               | Coordinates of the segment            |
| `catchment_id`                        | Catchment area ID                     |
| `elevation_m`                         | Elevation (meters)                    |
| `dem_source`                          | Digital elevation model source        |
| `land_use`                            | Land use classification               |
| `soil_group`                          | Soil group                            |
| `drainage_density_km_per_km2`         | Drainage density                      |
| `storm_drain_proximity_m`             | Proximity to storm drain (meters)     |
| `storm_drain_type`                    | Type of storm drain                   |
| `rainfall_source`                     | Source of rainfall data               |
| `historical_rainfall_intensity_mm_hr` | Historical rainfall intensity (mm/hr) |
| `return_period_years`                 | Return period (years)                 |
| `risk_labels`                         | Risk descriptors / tags               |

🔹 Beginner-Level Queries (10)
| #  | Query Description                                           |
| -- | ----------------------------------------------------------- |
| 1  | Select all records                                          |
| 2  | Display only city_name, admin_ward, risk_labels             |
| 3  | Filter rows where `land_use = 'Residential'`                |
| 4  | List distinct city names                                    |
| 5  | Count records per city                                      |
| 6  | Average rainfall intensity per city                         |
| 7  | Show all segments where elevation < 0                       |
| 8  | Order dataset by storm drain proximity (DESC)               |
| 9  | Filter rows where soil_group = 'D' and drainage_density > 5 |
| 10 | Rows where `risk_labels` contains `ponding_hotspot`         |

-- 🔹 Intermediate-Level Queries (10)

-- 1️⃣ Group by city and land use with segment count

-- 2️⃣ Top 5 highest rainfall intensity segments

-- 3️⃣ Average storm drain proximity per drain type

-- 4️⃣ CASE expression for rainfall intensity (Low/Medium/High)

-- 5️⃣ Find cities where average drainage density > 7

-- 6️⃣ Subquery: rainfall intensity > city average

-- 7️⃣ Most frequent soil group per city

-- 8️⃣ Rank segments by elevation per city

-- 9️⃣ Cumulative rainfall per city

-- 🔟 Create a view summarizing per city: count, avg elevation, avg storm drain proximity



-- 🔹 Advanced / Analytical-Level Queries (10)

-- 1️⃣ CTE to find max rainfall per city

-- 2️⃣ Median storm drain proximity per land use using PERCENTILE_CONT

-- 3️⃣ Identify top 10% of segments by drainage density

-- 4️⃣ Pivot table counts of storm drain type per city

-- 5️⃣ Cities where >50% of records have ponding_hotspot risk labels

-- 6️⃣ Correlation between elevation and rainfall intensity per city

-- 7️⃣ Categorize “Critical” segments based on multi-condition logic

-- 8️⃣ Rank cities by average return period

-- 9️⃣ Composite vulnerability score: (rainfall_intensity * drainage_density) / elevation

🚀 How to Run

1.Install PostgreSQL (or use DBeaver CE).

2.Create the database and table using the SQL above.

3.Import your CSV into the table (DBeaver → Table → Import Data).

4.Run each SQL query in your SQL editor to see results.

📊 Why This Project

1.Urban flooding is a serious climate resilience challenge. This project demonstrates how relational databases and SQL analytics can be used to:

2.Assess flood risk factors

3.Combine hydrological & urban data

4.Rank vulnerability of areas
