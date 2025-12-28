SELECT c.customer_id,
       c.first_name || ' ' || c.last_name AS full_name,
       SUM(p.amount)                      AS amount
FROM payment p
         LEFT JOIN customer c USING (customer_id)
GROUP BY full_name, c.customer_id
HAVING SUM(p.amount) > 200
ORDER BY amount DESC;