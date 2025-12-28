-- Оператор HAVING в SQL используется для фильтрации групп после выполнения группировки (GROUP BY).
-- Он работает аналогично WHERE, но применяется не к отдельным строкам, а к сгруппированным данным (после агрегации).

-- Посчитать сумму всех товаров в продаже сгруппированных по категориям и продажи которых не прекращены
SELECT category_id,
       ROUND(SUM(unit_price * units_in_stock)::numeric, 2) AS sum_cost_products_in_category,
       discontinued
FROM products
WHERE discontinued != 1
GROUP BY category_id, discontinued
ORDER BY sum_cost_products_in_category DESC;
-- Но теперь нужно после получения результатов со всеми фильтрами
-- произвести дополнительную выборку которая будет опираться на уже полученные данные после GROUP BY.
-- Используем HAVING
SELECT category_id,
       ROUND(SUM(unit_price * units_in_stock)::numeric, 2) AS sum_cost_products_in_category,
       discontinued
FROM products
WHERE discontinued != 1
GROUP BY category_id, discontinued
HAVING SUM(unit_price * units_in_stock) > 10000
ORDER BY sum_cost_products_in_category DESC;