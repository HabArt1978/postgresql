-- LIKE, NOT LIKE, ILIKE, NOT ILIKE

-- Следующий пример использует оператор LIKE для поиска клиентов, чьи имена содержат строку er:

-- SELECT first_name,
--        last_name
-- FROM customer
-- WHERE first_name LIKE '%er%'
-- ORDER BY first_name;

-- Шаблон _her% соответствует любым строкам, удовлетворяющим следующим условиям:
--
-- Первый символ может быть чем угодно.
-- Следующие символы должны быть 'her'.
-- Может быть любое число (включая ноль) символов после 'her'.

-- SELECT first_name,
--        last_name
-- FROM customer
-- WHERE first_name LIKE '_her%'
-- ORDER BY first_name;

-- SELECT first_name,
--        last_name
-- FROM customer
-- WHERE first_name NOT LIKE 'Jen%'
-- ORDER BY first_name;

-- Оператор PostgreSQL ILIKE, который похож на оператор LIKE, но позволяет сопоставлять без учета регистра. Например:

SELECT first_name,
       last_name
FROM customer
WHERE first_name ILIKE 'BAR%';