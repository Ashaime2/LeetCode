-- ═══════════════════════════════════════════════════════
--  Problem  : 1757. Recyclable and Low Fat Products
--  URL      : https://leetcode.com/problems/recyclable-and-low-fat-products/submissions/2208733822/?envType=study-plan-v2&envId=top-sql-50
--  Difficulty : Easy
--  Language : MySQL
--  Runtime  : 607 ms
--  Memory   : 0B
--  Solved   : December 3, 2026
-- ═══════════════════════════════════════════════════════

# Write your MySQL query statement below
SELECT product_id FROM Products
WHERE low_fats = 'Y' AND recyclable = 'Y';