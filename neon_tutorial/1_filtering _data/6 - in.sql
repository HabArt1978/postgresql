-- Следующее утверждение использует равные (=) и операторы OR вместо оператора IN, который эквивалентен вышеуказанному запросу:
-- SELECT film_id,
--        title
-- FROM film
-- WHERE film_id = 1
--    OR film_id = 2
--    OR film_id = 3;

SELECT film_id,
       title
FROM film
WHERE film_id IN (1, 2, 3);