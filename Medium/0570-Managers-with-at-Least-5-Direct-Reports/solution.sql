-- ═══════════════════════════════════════════════════════
--  Problem  : 0570. Managers with at Least 5 Direct Reports
--  URL      : https://leetcode.com/problems/managers-with-at-least-5-direct-reports/submissions/2208795009/?envType=study-plan-v2&envId=top-sql-50
--  Difficulty : Medium
--  Language : MySQL
--  Runtime  : 353 ms
--  Memory   : 0B
--  Solved   : December 3, 2026
-- ═══════════════════════════════════════════════════════

SELECT name 
FROM Employee 
WHERE id IN (
    SELECT managerId
    FROM Employee
    GROUP BY managerId
    HAVING COUNT(*)>=5
)