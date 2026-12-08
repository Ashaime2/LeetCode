-- ═══════════════════════════════════════════════════════
--  Problem  : 1193. Monthly Transactions I
--  URL      : https://leetcode.com/problems/monthly-transactions-i/?envType=study-plan-v2&envId=top-sql-50
--  Difficulty : Medium
--  Language : MySQL
--  Runtime  : 74 ms
--  Memory   : 0B
--  Solved   : December 8, 2026
-- ═══════════════════════════════════════════════════════

SELECT DATE_FORMAT(trans_date, '%Y-%m') month, country, COUNT(id) trans_count, COUNT(CASE WHEN state='approved' THEN 1 ELSE null END) approved_count, SUM(amount) trans_total_amount, SUM(state='approved') approved_total_amount
FROM Transactions 
GROUP BY DATE_FORMAT(trans_date, '%Y-%m'), country