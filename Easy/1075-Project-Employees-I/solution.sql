-- ═══════════════════════════════════════════════════════
--  Problem  : 1075. Project Employees I
--  URL      : https://leetcode.com/problems/project-employees-i/submissions/2209176078/?envType=study-plan-v2&envId=top-sql-50
--  Difficulty : Easy
--  Language : MySQL
--  Runtime  : 834 ms
--  Memory   : 0B
--  Solved   : December 4, 2026
-- ═══════════════════════════════════════════════════════

# Write your MySQL query statement below
SELECT p.project_id, ROUND(AVG(experience_years),2) average_years
FROM Employee e JOIN Project p
ON p.employee_id = e.employee_id
GROUP BY p.project_id
