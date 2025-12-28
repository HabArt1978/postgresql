-- Самоприсоединение - это регулярное присоединение, которое соединяет таблицу с собой. На практике, вы обычно используете самоприсоединение для запроса иерархических данных или сравнения строк в одной и той же таблице.
-- Для создания самоприсоединения, вы дважды указываете одну и ту же таблицу с разными псевдонимами таблицы и предоставляете условие соединения после ключевого слова ON.

-- CREATE TABLE employee_hierarchy
-- (
--     employee_id INT PRIMARY KEY,
--     first_name  VARCHAR(255),
--     last_name   VARCHAR(255),
--     manager_id  INT DEFAULT NULL
-- );

-- INSERT INTO employee_hierarchy (employee_id, first_name, last_name, manager_id)
-- VALUES (1, 'Windy', 'Hays', NULL),
--        (2, 'Ava', 'Christensen', 1),
--        (3, 'Hassan', 'Conner', 1),
--        (4, 'Anna', 'Reeves', 2),
--        (5, 'Sau', 'Norman', 2),
--        (6, 'Kelsie', 'Hays', 3),
--        (7, 'Tory', 'Goff', 3),
--        (8, 'Salley', 'Lester', 3);

-- CREATE TABLE person
-- (
--     id        SERIAL PRIMARY KEY,
--     name      VARCHAR(250),
--     mather_id INT,
--     father_id INT,
--     year_born INT
-- );


-- INSERT INTO person (id, name, mother_id, father_id, year_born)
-- VALUES (1, 'Anna Smith', NULL, NULL, 1945),  -- первая генерация, родители неизвестны
--        (2, 'John Smith', NULL, NULL, 1942),
--
--        (3, 'Mary Johnson', NULL, NULL, 1948),
--        (4, 'Robert Johnson', NULL, NULL, 1944),
--
--        (5, 'Linda Smith', 1, 2, 1970),       -- дочь Анны и Джона
--        (6, 'Michael Smith', 1, 2, 1972),
--
--        (7, 'Patricia Johnson', 3, 4, 1973),  -- дочь Мэри и Роберта
--        (8, 'William Johnson', 3, 4, 1971),
--
--        (9, 'Barbara Smith', 5, 6, 1995),     -- дочь Линды и Майкла
--        (10, 'James Smith', 5, 6, 1997),
--
--        (11, 'Jennifer Johnson', 7, 8, 2000), -- дочь Патриции и Уильяма
--        (12, 'David Johnson', 7, 8, 1998),
--
--        (13, 'Susan Smith', 9, 10, 2020),     -- новое поколение
--        (14, 'Christopher Smith', 9, 10, 2022),
--
--        (15, 'Elizabeth Johnson', 11, 12, 2021),
--        (16, 'Matthew Johnson', 11, 12, 2023);


SELECT CONCAT(e.first_name, ' ', e.last_name) employee,
       CONCAT(m.first_name, ' ', m.last_name) manager
FROM employee_hierarchy e
         LEFT JOIN employee_hierarchy m ON e.manager_id = m.employee_id;

SELECT m.first_name || ' ' || m.last_name AS manager,
       COUNT(e.employee_id)               AS count_of_employees
FROM employee_hierarchy e
         INNER JOIN employee_hierarchy m ON e.manager_id = m.employee_id
GROUP BY m.first_name, m.last_name
ORDER BY count_of_employees;

SELECT ff.film_id,
       ff.title,
       ff.length
FROM film ff
         LEFT JOIN film sf ON ff.length = sf.length
GROUP BY ff.title, ff.length, ff.film_id
ORDER BY ff.film_id;

SELECT p.name                                          AS person,
       (EXTRACT(YEAR FROM CURRENT_DATE) - p.year_born) AS age,
       m.name                                          AS mother,
       f.name                                          AS father
FROM person p
         INNER JOIN person m ON m.id = p.mother_id
         INNER JOIN person f ON f.id = p.father_id;

