-- COUNT()

SELECT COUNT(country)
FROM employees;

SELECT COUNT(DISTINCT country) AS count_of_country
FROM employees;

-- MIN() , MAX()
-- Найти самый старый заказ или самый последний заказ из London

SELECT ship_city, MIN(order_date)
FROM orders
WHERE ship_city ILIKE ('London')
GROUP BY ship_city;

SELECT ship_city, MAX(order_date)
FROM orders
WHERE ship_city ILIKE ('London')
GROUP BY ship_city;

-- AVG() агрегатная функция для вычисления среднего арифметического значения в числовом столбце. Она автоматически игнорирует значения NULL.
-- Вычислим средний чек товара \\ Используем скалярные функции ROUND(), COALESCE()
SELECT AVG(unit_price) -- 28.83389609200614
FROM products;

SELECT ROUND(AVG(unit_price)::numeric, 2) AS avg_price -- 28.83
FROM products;
-- Гарантированно получить 2 знака после запятой (даже если результат целый, например, 15.00)
SELECT ROUND(AVG(unit_price)::numeric, 2)::numeric(10, 2) AS avg_price
FROM products;
-- Обработать случай, когда все значения unit_price — NULL (чтобы вместо NULL было 0.00)
SELECT COALESCE(ROUND(AVG(unit_price)::numeric, 2), 0.00) AS avg_price
FROM products;

-- SUM() - подсчитаем количество остатка товара
SELECT SUM(units_in_stock)
FROM products

