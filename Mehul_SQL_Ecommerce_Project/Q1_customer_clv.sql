-- Q1: CUSTOMER LIFETIME VALUE ANALYSIS
-- Purpose: Identify most valuable customers and their characteristics
-- Finding: All customers are one-time buyers (0% repeat rate)
-- Date: September 11, 2026

USE mehul_olist_sql;

-- Query 1: Top 20 customers by total spending
SELECT 
  o.customer_id,
  COUNT(DISTINCT o.order_id) as order_count,
  SUM(p.payment_value) as total_spent,
  AVG(p.payment_value) as avg_order_value,
  MAX(o.order_purchase_timestamp) as last_order_date,
  MIN(o.order_purchase_timestamp) as first_order_date
FROM orders o
JOIN order_payments p ON o.order_id = p.order_id
GROUP BY o.customer_id
ORDER BY total_spent DESC
LIMIT 20;

-- KEY FINDINGS:
-- 1. All top 20 customers have exactly 1 order (order_count = 1)
-- 2. first_order_date = last_order_date (same day = no repeat)
-- 3. Maximum customer spend: $13,664.08
-- 4. Customer Lifetime Value = Single Purchase Value (no repeats!)

-- BUSINESS INSIGHT:
-- CRITICAL: 0% repeat customer rate indicates no customer loyalty
-- Every customer is a one-time buyer
-- CLV is limited to single purchase value (~$160 average)

-- RECOMMENDATION:
-- Implement loyalty program to convert one-time buyers to repeat customers
-- Even converting 10% to repeat customers would double lifetime value
