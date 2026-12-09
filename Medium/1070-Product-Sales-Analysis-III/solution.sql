-- ═══════════════════════════════════════════════════════
--  Problem  : 1070. Product Sales Analysis III
--  URL      : https://leetcode.com/problems/product-sales-analysis-iii/submissions/2213203714/?envType=study-plan-v2&envId=top-sql-50
--  Difficulty : Medium
--  Language : MySQL
--  Runtime  : 1054 ms
--  Memory   : 0B
--  Solved   : December 9, 2026
-- ═══════════════════════════════════════════════════════

# Write your MySQL query statement below
SELECT First.product_id, year first_year, quantity, price 
FROM Sales
INNER JOIN (
    SELECT product_id, MIN(year) first_year 
    FROM Sales
    GROUP BY product_id
) First ON First.product_id = Sales.product_id
        AND First.first_year = Sales.year;