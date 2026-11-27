-- 262. Trips and Users (Hard)
-- https://leetcode.com/problems/trips-and-users/
-- Идея: два JOIN отбирают поездки с незаблокированными клиентом и водителем, затем считаем долю отмен за каждый день.

SELECT
    t.request_at AS "Day",
    ROUND(
        1.0 * (COUNT(*) - COUNT(CASE WHEN t.status = 'completed' THEN 1 END))
        / COUNT(*),
        2
    ) AS "Cancellation Rate"
FROM Trips t
JOIN Users c ON c.users_id = t.client_id AND c.banned = 'No'
JOIN Users d ON d.users_id = t.driver_id AND d.banned = 'No'
WHERE t.request_at BETWEEN '2013-10-01' AND '2013-10-03'
GROUP BY t.request_at;
