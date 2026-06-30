-- Find startups located in Bengaluru

SELECT startup_name, city_location
FROM startup_funding
WHERE city_location = 'Bengaluru';

-- Count startups in each city

SELECT city_location,
COUNT(*) AS total_startups
FROM startup_funding
GROUP BY city_location;

-- Top 10 startups by funding amount

SELECT startup_name,
amount_usd
FROM startup_funding
ORDER BY amount_usd DESC
LIMIT 10;

-- Cities having more than 50 startups

SELECT city_location,
COUNT(*) AS total_startups
FROM startup_funding
GROUP BY city_location
HAVING COUNT(*) > 50;

-- Startups beginning with the letter B

SELECT startup_name
FROM startup_funding
WHERE startup_name LIKE 'B%';

-- Average funding received by each investment type

SELECT investment_type,
COUNT(*) AS total_deals,
AVG(amount_usd) AS average_funding
FROM startup_funding
GROUP BY investment_type
ORDER BY average_funding DESC;