CREATE DATABASE AirlineProject;
GO

USE AirlineProject;
GO

CREATE TABLE airline_data (
    flight_id INT IDENTITY(1,1) PRIMARY KEY,
    airline VARCHAR(100),
    source VARCHAR(100),
    destination VARCHAR(100),
    journey_date DATE,
    dep_time TIME,
    arrival_time TIME,
    total_stops INT,
    price INT
);

CREATE TABLE airline_info (
    airline VARCHAR(100),
    airline_type VARCHAR(50),  -- Low-cost / Premium
    country VARCHAR(100)
);

INSERT INTO airline_info VALUES
('IndiGo', 'Low-cost', 'India'),
('Air India', 'Premium', 'India'),
('Jet Airways', 'Premium', 'India'),
('SpiceJet', 'Low-cost', 'India'),
('Vistara', 'Premium', 'India');

-- View data
SELECT * FROM airline_data;

-- Total flights
SELECT COUNT(*) AS total_flights
FROM airline_data;

-- Average ticket price
SELECT AVG(price) AS avg_price
FROM airline_data;

-- Get flights with airline details
SELECT 
    a.airline,
    a.source,
    a.destination,
    a.price,
    i.airline_type,
    i.country
FROM airline_data a
INNER JOIN airline_info i
    ON a.airline = i.airline;

    -- Show all flights 
SELECT 
    a.airline,
    a.source,
    a.destination,
    a.price,
    i.airline_type
FROM airline_data a
LEFT JOIN airline_info i
    ON a.airline = i.airline;

-- Airlines with no matching info
SELECT 
    a.airline
FROM airline_data a
LEFT JOIN airline_info i
    ON a.airline = i.airline
WHERE i.airline IS NULL;

__Average price by airline type

SELECT 
    i.airline_type,
    AVG(a.price) AS avg_price
FROM airline_data a
INNER JOIN airline_info i
    ON a.airline = i.airline
GROUP BY i.airline_type;

__Total flights per country

SELECT 
    i.country,
    COUNT(*) AS total_flights
FROM airline_data a
INNER JOIN airline_info i
    ON a.airline = i.airline
GROUP BY i.country;

__Most expensive airline

SELECT TOP 1
    a.airline,
    AVG(a.price) AS avg_price
FROM airline_data a
GROUP BY a.airline
ORDER BY avg_price DESC;

__Route with highest average price

SELECT 
    source,
    destination,
    AVG(price) AS avg_price
FROM airline_data
GROUP BY source, destination
ORDER BY avg_price DESC;

