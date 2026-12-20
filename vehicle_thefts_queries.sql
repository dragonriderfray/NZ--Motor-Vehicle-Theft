CREATE DATABASE IF NOT EXISTS vehicle_thefts;
USE vehicle_thefts;

-- Drop tables if they already exist (clean slate)
DROP TABLE IF EXISTS stolen_vehicles;
DROP TABLE IF EXISTS make_details;
DROP TABLE IF EXISTS locations;

-- Creating table for make details.
CREATE TABLE make_details (
make_id	INT PRIMARY KEY,
make_name VARCHAR(50),
make_type VARCHAR(50)
);

-- Creating table for locations.
CREATE TABLE locations(
location_id	INT PRIMARY KEY,
region VARCHAR(50),
country	VARCHAR(50),
population INT,
density DECIMAL(8,2)
);

-- Creating a table for the stolen vehicles
CREATE TABLE stolen_vehicles (
  vehicle_id INT PRIMARY KEY,
  vehicle_type VARCHAR(100),
  make_id INT,
  model_year INT,
  vehicle_desc VARCHAR(100),
  color VARCHAR(100),
  date_stolen DATE,
  location_id INT,
  FOREIGN KEY (make_id) REFERENCES make_details (make_id),
  FOREIGN KEY (location_id) REFERENCES locations (location_id)
);

-- Testing the imported data and their count.
SELECT * 
FROM locations;
SELECT COUNT(*) 
FROM locations;

SELECT * 
FROM make_details;
SELECT COUNT(*) 
FROM make_details;

SELECT COUNT(*) 
FROM stolen_vehicles;
SELECT * 
FROM stolen_vehicles;

-- Load the 14 records with no make or model year (skipped by the import wizard because of blank cells)
INSERT INTO stolen_vehicles (vehicle_id, vehicle_type, make_id, model_year, vehicle_desc, color, date_stolen, location_id) VALUES
(4539, 'Unknown', NULL, NULL, 'Unknown', 'Unknown', '2022-02-03', 102),
(4540, 'Unknown', NULL, NULL, 'Unknown', 'Unknown', '2021-10-09', 105),
(4541, 'Unknown', NULL, NULL, 'Unknown', 'Unknown', '2021-11-23', 102),
(4542, 'Unknown', NULL, NULL, 'Unknown', 'Unknown', '2022-02-22', 104),
(4543, 'Unknown', NULL, NULL, 'Unknown', 'Unknown', '2021-12-22', 109),
(4544, 'Unknown', NULL, NULL, 'Unknown', 'Unknown', '2022-04-04', 103),
(4546, 'Unknown', NULL, NULL, 'Unknown', 'Unknown', '2022-02-23', 102),
(4547, 'Unknown', NULL, NULL, 'Unknown', 'Unknown', '2021-10-19', 102),
(4548, 'Unknown', NULL, NULL, 'Unknown', 'Unknown', '2021-12-29', 102),
(4549, 'Unknown', NULL, NULL, 'Unknown', 'Unknown', '2022-02-18', 102),
(4550, 'Unknown', NULL, NULL, 'Unknown', 'Unknown', '2022-02-14', 109),
(4551, 'Unknown', NULL, NULL, 'Unknown', 'Unknown', '2022-03-09', 102),
(4552, 'Unknown', NULL, NULL, 'Unknown', 'Unknown', '2022-03-07', 109),
(4553, 'Unknown', NULL, NULL, 'Unknown', 'Unknown', '2022-03-14', 102);



-- ======================
-- ANALYTICAL QUERIES
-- ======================

-- A query that displays the oldest and newest car model in the dataset.
SELECT MIN(model_year) AS oldest_model, MAX(model_year) AS newest_model
FROM stolen_vehicles;

-- A query that shows the top 5 most stolen vehicle.
SELECT vehicle_type, COUNT(*) AS theft_count
FROM stolen_vehicles
GROUP BY vehicle_type
ORDER BY theft_count DESC
LIMIT 5;

-- A query that shows vehicle types stolen over 100 times.
SELECT vehicle_type, COUNT(*) AS theft_count
FROM stolen_vehicles
GROUP BY vehicle_type
HAVING COUNT(*) > 100
ORDER BY theft_count DESC;

-- A query that shows average model year by vehicle type.
SELECT vehicle_type, ROUND(AVG(model_year), 0) AS average_model_year
FROM stolen_vehicles
GROUP BY vehicle_type
ORDER BY average_model_year DESC;

-- The regions with the most theft in descending order.
SELECT l.region, COUNT(*) AS total_thefts
FROM stolen_vehicles sv
JOIN locations l
ON sv.location_id = l.location_id
GROUP BY l.region
ORDER BY total_thefts DESC;

-- The make type with the most theft.
SELECT md.make_type, COUNT(*) total_theft
FROM stolen_vehicles sv
JOIN make_details md
ON sv.make_id = md.make_id
GROUP BY make_type
ORDER BY total_theft DESC;
