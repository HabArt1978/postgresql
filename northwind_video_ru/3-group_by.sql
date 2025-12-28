-- Найдём количество заказов из США у которых вес больше 100

SELECT ship_country, COUNT(order_id) AS count_orders
FROM orders
WHERE freight > 100
  AND ship_country ILIKE ('USA')
GROUP BY ship_country
ORDER BY count_orders DESC;

-- Посчитать сумму всех товаров в продаже сгруппированных по категориям

SELECT category_id, ROUND(SUM(unit_price)::numeric, 2) AS sum_cost_products_in_category
FROM products
GROUP BY category_id
ORDER BY sum_cost_products_in_category DESC;