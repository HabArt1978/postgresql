SELECT customer_id,
       SUM(amount) amount
FROM payment
GROUP BY customer_id
HAVING SUM(amount) > 200
ORDER BY amount DESC;

SELECT store_id,
       COUNT(customer_id)
FROM customer
GROUP BY store_id
HAVING COUNT(customer_id) > 300;