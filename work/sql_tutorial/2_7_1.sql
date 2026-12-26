SELECT MAX(temp_lo) FROM weather;

SELECT city FROM weather
WHERE temp_lo = (SELECT MAX(temp_lo) FROM weather);

SELECT city, MAX(temp_lo)
FROM weather GROUP BY city;

SELECT city, MAX(temp_lo)
FROM weather GROUP BY city
HAVING MAX(temp_lo) < 40;

SELECT city, MAX(temp_lo)
FROM weather WHERE city LIKE 'S%'
GROUP BY city
HAVING MAX(temp_lo) < 40;
