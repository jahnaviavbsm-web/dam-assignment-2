CREATE TABLE renewable_energy (
    record_id          INTEGER PRIMARY KEY,
    country            TEXT,
    year               INTEGER,
    energy_type        TEXT NOT NULL,
    production_gwh     REAL,
    installed_capacity REAL,
    investments        REAL
);

PRAGMA table_info(renewable_energy);

INSERT INTO renewable_energy VALUES (1, 'India', 2020, 'Solar', 45000, 22000, 5000000000);
INSERT INTO renewable_energy VALUES (2, 'China', 2020, 'Wind', 52000, 25000, 6000000000);
INSERT INTO renewable_energy VALUES (3, 'USA', 2021, 'Hydro', 48000, 23000, 4500000000);
INSERT INTO renewable_energy VALUES (4, 'Germany', 2021, 'Solar', 42000, 20000, 4000000000);
INSERT INTO renewable_energy VALUES (5, 'France', 2022, 'Biomass', 50000, 24000, 4800000000);
INSERT INTO renewable_energy VALUES (6, 'India', 2022, 'Wind', 55000, 27000, 5500000000);
INSERT INTO renewable_energy VALUES (7, 'China', 2022, 'Solar', 60000, 30000, 7000000000);
INSERT INTO renewable_energy VALUES (8, 'USA', 2023, 'Geothermal', 47000, 22000, 4200000000);
INSERT INTO renewable_energy VALUES (9, 'Germany', 2023, 'Hydro', 49000, 23500, 4600000000);
INSERT INTO renewable_energy VALUES (10, 'France', 2023, 'Wind', 53000, 26000, 5100000000);
INSERT INTO renewable_energy VALUES (11, 'India', 2024, 'Solar', 58000, 28000, 6200000000);
INSERT INTO renewable_energy VALUES (12, 'China', 2024, 'Biomass', 51000, 24500, 4900000000);
INSERT INTO renewable_energy VALUES (13, 'India', 2020, 'Hydro', 49000, 24000, 4700000000);
INSERT INTO renewable_energy VALUES (14, 'China', 2021, 'Solar', 57000, 28000, 6500000000);
INSERT INTO renewable_energy VALUES (15, 'USA', 2021, 'Wind', 51000, 26000, 5300000000);
INSERT INTO renewable_energy VALUES (16, 'Germany', 2022, 'Biomass', 46000, 22000, 4300000000);
INSERT INTO renewable_energy VALUES (17, 'France', 2022, 'Solar', 44000, 21000, 4100000000);
INSERT INTO renewable_energy VALUES (18, 'India', 2023, 'Geothermal', 47000, 23000, 4400000000);
INSERT INTO renewable_energy VALUES (19, 'China', 2023, 'Hydro', 62000, 31000, 7200000000);
INSERT INTO renewable_energy VALUES (20, 'USA', 2023, 'Solar', 55000, 27000, 5800000000);
INSERT INTO renewable_energy VALUES (21, 'Germany', 2024, 'Wind', 52000, 25000, 5000000000);
INSERT INTO renewable_energy VALUES (22, 'France', 2024, 'Biomass', 48000, 23000, 4600000000);
INSERT INTO renewable_energy VALUES (23, 'India', 2021, 'Solar', 53000, 26000, 5400000000);
INSERT INTO renewable_energy VALUES (24, 'China', 2020, 'Geothermal', 45000, 22000, 4200000000);
INSERT INTO renewable_energy VALUES (25, 'USA', 2022, 'Biomass', 49000, 24000, 4800000000);
INSERT INTO renewable_energy VALUES (26, 'Germany', 2020, 'Hydro', 50000, 24500, 4900000000);
INSERT INTO renewable_energy VALUES (27, 'France', 2021, 'Wind', 51000, 25000, 5100000000);
INSERT INTO renewable_energy VALUES (28, 'India', 2024, 'Hydro', 56000, 27500, 5700000000);
INSERT INTO renewable_energy VALUES (29, 'China', 2024, 'Wind', 65000, 32000, 7500000000);
INSERT INTO renewable_energy VALUES (30, 'USA', 2020, 'Solar', 46000, 22500, 4400000000);
INSERT INTO renewable_energy VALUES (31, 'Germany', 2023, 'Geothermal', 47000, 23000, 4500000000);
INSERT INTO renewable_energy VALUES (32, 'France', 2020, 'Hydro', 49000, 24000, 4700000000);
INSERT INTO renewable_energy VALUES (33, 'India', 2022, 'Biomass', 50000, 24500, 4900000000);
INSERT INTO renewable_energy VALUES (34, 'China', 2022, 'Hydro', 61000, 30000, 7000000000);
INSERT INTO renewable_energy VALUES (35, 'USA', 2024, 'Wind', 58000, 28500, 6100000000);
INSERT INTO renewable_energy VALUES (36, 'Germany', 2021, 'Solar', 48000, 23500, 4600000000);
INSERT INTO renewable_energy VALUES (37, 'France', 2023, 'Geothermal', 46000, 22000, 4300000000);
INSERT INTO renewable_energy VALUES (38, 'India', 2020, 'Wind', 52000, 25500, 5200000000);
INSERT INTO renewable_energy VALUES (39, 'China', 2021, 'Biomass', 54000, 26500, 5500000000);
INSERT INTO renewable_energy VALUES (40, 'USA', 2022, 'Hydro', 53000, 26000, 5400000000);
INSERT INTO renewable_energy VALUES (41, 'Germany', 2024, 'Biomass', 51000, 25000, 5000000000);
INSERT INTO renewable_energy VALUES (42, 'France', 2024, 'Solar', 55000, 27000, 5600000000);

SELECT COUNT(*) AS renewable_energy_records
FROM renewable_energy;

SELECT *
FROM renewable_energy;

SELECT country, energy_type, production_gwh
FROM renewable_energy;

SELECT DISTINCT energy_type
FROM renewable_energy;

SELECT DISTINCT
    country,
    energy_type
FROM
    renewable_energy;
    
 SELECT
    energy_type AS "ENERGY TYPE",
    production_gwh AS "PRODUCTION (GWh)"
FROM
    renewable_energy;   
    
 SELECT energy_type
FROM renewable_energy
WHERE energy_type = 'Solar';
    
    
SELECT energy_type
FROM renewable_energy
WHERE energy_type != 'Solar';

SELECT energy_type, production_gwh
FROM renewable_energy
WHERE production_gwh >= 50000;

SELECT energy_type, production_gwh
FROM renewable_energy
WHERE energy_type = 'Solar' AND production_gwh < 50000;

SELECT country, energy_type, production_gwh
FROM renewable_energy
WHERE energy_type IN ('Solar', 'Wind');

SELECT *
FROM renewable_energy
WHERE NOT energy_type = 'Solar'
  AND production_gwh < 50000;
  
SELECT energy_type, production_gwh
FROM renewable_energy
WHERE production_gwh BETWEEN 20000 AND 50000;
  
  SELECT DISTINCT energy_type
FROM renewable_energy;
  
SELECT country, energy_type
FROM renewable_energy
WHERE energy_type IN ('Solar', 'Wind', 'Hydro');

SELECT DISTINCT country
FROM renewable_energy;

SELECT country, energy_type
FROM renewable_energy
WHERE country NOT IN ('India', 'China');

SELECT country, production_gwh
FROM renewable_energy
ORDER BY production_gwh DESC
LIMIT 10;

SELECT *
FROM renewable_energy
WHERE energy_type = 'Solar' OR energy_type = 'Wind';

SELECT *
FROM renewable_energy
WHERE country LIKE 'I%';

SELECT SUM(production_gwh) AS total_production
FROM renewable_energy;

SELECT AVG(production_gwh) AS average_production
FROM renewable_energy;

SELECT MIN(production_gwh) AS lowest_production
FROM renewable_energy;

SELECT energy_type, AVG(production_gwh)
FROM renewable_energy
GROUP BY energy_type;

SELECT country, SUM(production_gwh)
FROM renewable_energy
GROUP BY country
HAVING SUM(production_gwh) > 100000;

CREATE TABLE countries (
    country_id INTEGER PRIMARY KEY,
    country TEXT,
    region TEXT
);

INSERT INTO countries VALUES (1, 'India', 'Asia');
INSERT INTO countries VALUES (2, 'China', 'Asia');
INSERT INTO countries VALUES (3, 'USA', 'North America');
INSERT INTO countries VALUES (4, 'Germany', 'Europe');
INSERT INTO countries VALUES (5, 'France', 'Europe');

SELECT renewable_energy.country, countries.region,
       renewable_energy.energy_type
FROM renewable_energy
INNER JOIN countries
ON renewable_energy.country = countries.country;

SELECT renewable_energy.country, countries.region
FROM renewable_energy
LEFT JOIN countries
ON renewable_energy.country = countries.country;

SELECT energy_type, AVG(production_gwh)
FROM renewable_energy
GROUP BY energy_type
ORDER BY AVG(production_gwh) DESC;

