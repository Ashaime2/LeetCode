-- ═══════════════════════════════════════════════════════
--  Problem  : 1068. Product Sales Analysis I
--  URL      : https://leetcode.com/problems/product-sales-analysis-i/submissions/2208749406/?envType=study-plan-v2&envId=top-sql-50
--  Difficulty : Easy
--  Language : MySQL
--  Runtime  : 1282 ms
--  Memory   : 0B
--  Solved   : December 3, 2026
-- ═══════════════════════════════════════════════════════

# Write your MySQL query statement below
SELECT p.product_name, s.year, s.price 
FROM Product p JOIN Sales s 
ON p.product_id = s.product_id