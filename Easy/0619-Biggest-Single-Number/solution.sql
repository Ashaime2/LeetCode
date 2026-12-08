-- ═══════════════════════════════════════════════════════
--  Problem  : 0619. Biggest Single Number
--  URL      : https://leetcode.com/problems/biggest-single-number/submissions/2212439942/?envType=study-plan-v2&envId=top-sql-50
--  Difficulty : Easy
--  Language : MySQL
--  Runtime  : 374 ms
--  Memory   : 0B
--  Solved   : December 8, 2026
-- ═══════════════════════════════════════════════════════

# Write your MySQL query statement below
SELECT MAX(numero) num
FROM (SELECT num numero, COUNT(num) compte FROM MyNumbers GROUP BY num) a
WHERE compte = 1