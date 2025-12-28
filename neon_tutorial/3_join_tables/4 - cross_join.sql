-- CREATE TABLE shifts
-- (
--     shift_number int
-- );

-- INSERT INTO shifts (shift_number)
-- VALUES (1),
--        (2),
--        (3);

SELECT e.first_name || ' ' || e.last_name AS full_name,
       s.shift_number
FROM employees e
         CROSS JOIN shifts s;
