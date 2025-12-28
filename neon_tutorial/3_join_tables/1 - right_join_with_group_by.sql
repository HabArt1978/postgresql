SELECT f.title,
       COUNT(i.inventory_id) AS copy_count

FROM inventory i
         RIGHT JOIN film f USING (film_id)
GROUP BY f.title
ORDER BY copy_count;
















