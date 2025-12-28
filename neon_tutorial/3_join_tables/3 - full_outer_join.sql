-- https://chatgpt.com/g/g-p-690f69d3536c819192968bc0b7140537-postgresql/c/691e1f84-1aa0-8325-8354-ea7a6b113f7b


-- 1. Create tables
-- CREATE TABLE departments
-- (
--     department_id   serial PRIMARY KEY,
--     department_name VARCHAR(255) NOT NULL
-- );
--
-- CREATE TABLE employees_with_departments
-- (
--     employee_id   serial PRIMARY KEY,
--     employee_name VARCHAR(255),
--     department_id INTEGER
-- );

-- 2. Insert values
-- INSERT INTO departments (department_name)
-- VALUES ('Sales'),
--        ('Marketing'),
--        ('HR'),
--        ('IT'),
--        ('Production');

-- INSERT INTO employees_with_departments (employee_name, department_id)
-- VALUES ('Bette Nicholson', 1),
--        ('Christian Gable', 1),
--        ('Joe Swank', 2),
--        ('Fred Costner', 3),
--        ('Sandra Kilmer', 4),
--        ('Julia Mcqueen', NULL);


SELECT d.department_name,
       ed.employee_name
FROM departments d
         FULL OUTER JOIN employees_with_departments ed
                         ON ed.department_id = d.department_id
WHERE ed.employee_name ISNULL
   OR d.department_name ISNULL;

SELECT d.department_name,
       COUNT(ed.employee_name) AS count_employees
FROM departments d
         FULL OUTER JOIN employees_with_departments ed
                         ON ed.department_id = d.department_id
WHERE d.department_name IS NOT NULL
GROUP BY d.department_name;


