### Shemar Fray
###   Introduction to Data Science
###   Final Project Fall 2026

## Dataset: Motor Vehicle Thefts. 
This dataset contains stolen vehicle data from the New Zealand police department's vehicle of interest database containing 6 months of data. Each record represents a single stolen vehicle, with data on vehicle type, make, year, color, date stolen and region stolen. Two additional relatable tables were included in the analysis; make_details and locations.

NZ Police vehicle-of-interest database, accessed and downloaded through Maven Analytics, Public Domain licence.

## Part A

Four questions I answered about my data in the analysis are:
1. Which regions have the most thefts between Oct 2021 and Apr 2022?
2. What is the top 5 most stolen vehicle type?
3. What month recorded the highest number of thefts?
4. What is the most common theft among the make type of vehicles?

## Data Dictionary
| Table | Column | Type / Key | Description | Quality observations |
|---|---|---|---|---|
| stolen_vehicles | vehicle_id | INT / Primary Key | A unique ID assigned to each stolen vehicle. | 14 rows were duplicates of another record except for the ID |
| stolen_vehicles | vehicle_type | VARCHAR(100) | The category or type of vehicle stolen (e.g. car motorcycle truck). | 25 values at the end were blank and replaced with Unknown |
| stolen_vehicles | make_id | INT / Foreign Key | Identifies the manufacturer of the stolen vehicle. | 14 records ID 4539-4553 are blank. Records with no make were dropped out of join. |
| stolen_vehicles | model_year | INT | The manufacturing year of the vehicle model. | 1940, 1943 and 1957 are outliers, 14 records ID 4539-4553 are blank |
| stolen_vehicles | vehicle_desc | VARCHAR(100) | A description providing additional details about the stolen vehicle. | 51 descriptions have numbers only, 32 descriptions were blank and replaced with Unknown.   |
| stolen_vehicles | color | VARCHAR(100) | The exterior colour of the stolen vehicle. | 14 records (IDs 4539–4553) were blank and replaced with Unknown |
| stolen_vehicles | date_stolen | DATE | The date on which the vehicle was reported stolen. | Stored as text and was converted to date |
| stolen_vehicles | location_id | INT / Foreign Key | Identifies the location where the vehicle was stolen. | No issues found |
| make_details | make_id | INT / Primary Key | A unique ID assigned to each vehicle manufacturer. | No issues found |
| make_details | make_name | VARCHAR(50) | The name of the vehicle manufacturer. | landrover overlapped Land Rover and was changed to Land Rover. Toyota and Lexus remained separate. Mitsubishio Fuso changed to Mitsubishi. |
| make_details | make_type | VARCHAR(50) | Describes the category or classification of the vehicle manufacturer. | No issues found |
| locations | location_id | INT / Primary Key | A unique ID assigned to each geographical location. | No issues found |
| locations | region | VARCHAR(50) | The region or administrative area where the vehicle theft occurred. | Three regions have zero thefts (Tasman, Marlborough, West Coast) |
| locations | country | VARCHAR(50) | The country in which the vehicle theft occurred. | No issues found. Always New Zealand |
| locations | population | INT | The total population of the specified geographical location. | No issues found |
| locations | density | DECIMAL(8,2) | The population density of the specified geographical location. | No issues found |


## Part B
Excel Link: https://1drv.ms/x/c/9320101cb6b33bed/IQC98-0HRV8hR6uRSvhyzIIYAWZlrr5S7h_6ctfpLYEItlI?e=aB7vuH

### Data Cleaning Summary
Replaced missing values in text columns with "Unknown" to retain records that still contained useful date and location information.
Changed "landrover" to "Land Rover" (Cell B70).
Changed "Mitsubishio Fuso" to "Mitsubishi" (Cell B82), as the original name was not recognised.
Removed 14 duplicate records to prevent duplicate entries from affecting the analysis.
The stolen_date was converted from text to date. 
Outliers and numeric descriptions are kept as these values are valid and removing them would skew analytical results.


### Calculated Columns
Created 4 additional columns; 
vehicle_age (YEAR - model_year), 
theft_day (DAY from stolen_date), 
theft_month (MONTH from stolen-date), 
Region; used XLOOKUP to pull data from the locations sheet.


### Statistics Summary

Vehicle Age Statistical Summary
- Average vehicle age: 16.41 years.
- Median and mode: Both are 16 years, indicating that 16 is the most common vehicle age.
- Oldest vehicle: 81 years.
- Youngest vehicle: 0 years.
- Standard deviation: 9.12 years, showing the variation in vehicle ages.
- Interquartile range (IQR): 12 years (Q1 = 10, Q3 = 22).
- Upper fence: 40 years.
- Outliers: 71 vehicles were identified as outliers because they were over 40 years old. These records can be identified by filtering the vehicle age column for values greater than 40. The outliers were investigated and have found to be either classical or vintage vehicles or trailer homes occupied for years.
-  

![alt text](image-8.png)
![alt text](image-9.png)


## Part C

## SQL Queries and screenshot
Full script in vehicle_thefts_queries.sql


A query that displays the oldest and newest car model in the dataset.

![alt text](image-1.png)

The image below can be used to answer the question:
Whats the top 5 most stolen vehicle type?

![alt text](image-2.png)

A query that shows vehicle types stolen over 100 times. 

![alt text](image-3.png)

A query that shows average model year by vehicle type.

![alt text](image-4.png)

The regions with the most theft in descending order

![alt text](image-5.png)

The image below can be used to answer the question:
What is the most common theft among the make type of vehicles

![alt text](image-6.png)


## Part D

Tableau Public Link: https://public.tableau.com/app/profile/shemar.fray/viz/DSFP-FinalProjectShemarFray/VehicletheftsinNewZealandOct2021Apr2022

The image can be used to answer the following questions: 
Which regions have the most thefts between Oct 2021 and Apr 2022?
Whats the top 5 most stolen vehicle type?
What month recorded the highest number of thefts?

![alt text](image-7.png)

## Executive Summary
Between October 2021 and April 2022, the NZ Police database recorded a total of 4,539 stolen vehicles after the data was cleaned and prepared for analysis. The analysis highlights the areas with the highest number of vehicle thefts, the most commonly stolen vehicle types, and how theft numbers changed over the period.

## Key Findings
Auckland recorded the highest number of vehicle thefts, with 1,633 cases, accounting for approximately 36% of all reported thefts. Canterbury followed with 658 cases.

Five vehicle types accounted for approximately 77% of all thefts. These included station wagons (942), saloons (849), hatchbacks (641), trailers (581), and utilities (465).

Vehicle thefts increased over the period analysed, rising from 462 cases in October to 1,050 in March. April was excluded from this comparison because the dataset only contained six days of records for that month.

## Recommendations
Prioritise vehicle theft prevention campaigns in Auckland and Canterbury, as these regions recorded the highest number of thefts. However, theft rates should also be considered in relation to population size to provide a fairer comparison.

Increase public awareness among owners of the five most frequently stolen vehicle types, particularly station wagons, saloons, hatchbacks, trailers, and utilities.

Consider allocating additional resources during months with higher reported thefts. However, collecting data over a full year would help determine whether these increases are part of a seasonal trend.


## Part E

This dataset contains no personal information: no owner names, plate numbers or addresses. It comes from the NZ Police vehicle-of-interest database and is published under a Public Domain licence. It covers a single six-month period (Oct 2021 to Apr 2022), so seasonal patterns and long-term trends can't be separated, and April has only six days of data. The data records reported thefts only, so it undercounts thefts that were never reported or recorded. Regional totals are raw counts, not rates, so Auckland's high total partly reflects its larger population. Three regions (Tasman, Marlborough and West Coast) recorded zero thefts, which may be a data gap and not a genuine absence. My cleaning choices also affect results: I removed 14 records that matched an earlier record except for the ID, which may have removed genuine repeat thefts, and 14 records with no make or details were kept but drop out of the make-type JOIN. Because of this, the findings should guide further questions, not support conclusions about specific regions or vehicle owners.
