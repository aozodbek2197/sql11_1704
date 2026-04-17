-- 1-mashq
WITH ranked AS (
    SELECT 
        d.name AS Department,
        e.name AS Employee,
        e.salary,
        DENSE_RANK() OVER (PARTITION BY d.name ORDER BY e.salary DESC) AS rnk
    FROM employees e
    JOIN departments d ON e.department_id = d.id
)
SELECT Department, Employee, salary
FROM ranked
WHERE rnk <= 3
ORDER BY Department, rnk;
-- 2-mashq
SELECT 
    t.request_at AS Day,
    ROUND(
        SUM(CASE WHEN t.status != 'completed' THEN 1 ELSE 0 END) * 1.0 / 
        COUNT(*), 2
    ) AS "Cancellation Rate"
FROM trips t
JOIN users u1 ON t.client_id = u1.users_id AND u1.banned = 'No'
JOIN users u2 ON t.driver_id = u2.users_id AND u2.banned = 'No'
WHERE t.request_at BETWEEN '2013-10-01' AND '2013-10-03'
GROUP BY t.request_at;
