-- SELECT address,
--        address2
-- FROM address
-- WHERE address2 IS NULL;

SELECT address,
       address2
FROM address
WHERE address2 IS NOT NULL;

-- Обратите внимание, что адрес 2 является пустым, а не NULL. Это хороший пример плохой практики, когда речь заходит о хранении пустых строк и NULL в одном столбце.