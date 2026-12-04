-- ═══════════════════════════════════════════════════════
--  Problem  : 1075. Project Employees I
--  URL      : https://leetcode.com/problems/project-employees-i/submissions/2209176884/?envType=study-plan-v2&envId=top-sql-50
--  Difficulty : Easy
--  Language : MySQL
--  Runtime  : 706 ms
--  Memory   : 0B
--  Solved   : December 4, 2026
-- ═══════════════════════════════════════════════════════

SELECT p.project_id,
       ROUND(AVG(e.experience_years), 2) AS average_years
FROM Project p
JOIN Employee e
ON p.employee_id = e.employee_id
GROUP BY p.project_id;