SELECT country.country,
       COUNT(DISTINCT customer.customer_id) AS customer_count,
       COALESCE(SUM(payment.amount), 0) AS total_sales
FROM country
LEFT JOIN city
ON country.country_id = city.country_id
LEFT JOIN address
ON city.city_id = address.city_id
LEFT JOIN customer
ON address.address_id = customer.address_id
LEFT JOIN payment
ON customer.customer_id = payment.customer_id
GROUP BY country.country_id, country.country
ORDER BY total_sales DESC;
