-- Оператор DISTINCT в SQL используется для исключения дублирующихся строк из результирующего набора данных запроса SELECT.

SELECT country
FROM employees;

SELECT DISTINCT country
FROM employees;

-- Результирующий набор для пары уникальных строк.

SELECT city, country
FROM employees;

SELECT DISTINCT city, country
FROM employees;