-- SELECT c.customer_id,
--        c.first_name || ' ' || c.last_name AS full_name,
--        SUM(p.amount)                      AS total_amount
-- FROM customer c
--          LEFT JOIN payment p USING (customer_id)
-- GROUP BY c.customer_id
-- ORDER BY total_amount;

-- SELECT c.customer_id,
--        c.first_name || ' ' || c.last_name AS full_name,
--        SUM(p.amount)                      AS total_amount
-- FROM customer c
--          LEFT JOIN payment p USING (customer_id)
-- GROUP BY c.customer_id
-- ORDER BY total_amount DESC
-- LIMIT 5;

-- SELECT inventory_id,
--        COUNT(rental_id) AS number_of_rents
-- FROM rental
-- GROUP BY inventory_id
-- ORDER BY number_of_rents DESC;

SELECT staff_id,
       SUM(amount) AS amount_sum
FROM payment
GROUP BY staff_id;





