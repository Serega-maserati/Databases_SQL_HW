-- 185. Department Top Three Salaries (Hard)
-- https://leetcode.com/problems/department-top-three-salaries/
-- Идея: DENSE_RANK нумерует уникальные зарплаты по убыванию в каждом отделе.

WITH m AS (
    SELECT e.name AS Employee, d.name AS Department,
           DENSE_RANK() OVER (PARTITION BY d.id ORDER BY e.salary DESC) AS rating, e.salary
    FROM Employee e
    JOIN Department d ON e.departmentId = d.id
)
SELECT m.Department, m.Employee, m.salary
FROM m
WHERE m.rating <= 3;
