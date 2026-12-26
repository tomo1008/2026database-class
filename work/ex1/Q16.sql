SELECT category.name AS category_name,
       COUNT(DISTINCT rental.rental_id) AS rental_count,
       COALESCE(SUM(payment.amount), 0) AS total_sales
FROM category
LEFT JOIN film_category
ON category.category_id = film_category.category_id
LEFT JOIN inventory
ON film_category.film_id = inventory.film_id
LEFT JOIN rental
ON inventory.inventory_id = rental.inventory_id
LEFT JOIN payment
ON rental.rental_id = payment.rental_id
GROUP BY category.category_id, category.name
ORDER BY rental_count DESC;
