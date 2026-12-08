-- ═══════════════════════════════════════════════════════
--  Problem  : 1174. Immediate Food Delivery II
--  URL      : https://leetcode.com/problems/immediate-food-delivery-ii/submissions/2212521242/?envType=study-plan-v2&envId=top-sql-50
--  Difficulty : Medium
--  Language : MySQL
--  Runtime  : 701 ms
--  Memory   : 0B
--  Solved   : December 8, 2026
-- ═══════════════════════════════════════════════════════

SELECT 
    ROUND(
        100 * AVG(order_date = customer_pref_delivery_date), 
    2) AS immediate_percentage
FROM Delivery
WHERE (customer_id, order_date) IN (
    SELECT customer_id, MIN(order_date)
    FROM Delivery
    GROUP BY customer_id
);