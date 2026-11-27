-- 601. Human Traffic of Stadium (Hard)
-- https://leetcode.com/problems/human-traffic-of-stadium/
-- Идея: после отбора строк с people >= 100 разность id и ROW_NUMBER выделяет серии последовательных id.

WITH m AS (
    SELECT id, visit_date, people, id - ROW_NUMBER() OVER (ORDER BY id) AS grp
    FROM Stadium
    WHERE people >= 100
), n AS (
    SELECT id, visit_date, people, COUNT(*) OVER (PARTITION BY grp) AS series_length
    FROM m
)
SELECT id, visit_date, people
FROM n
WHERE series_length >= 3;
