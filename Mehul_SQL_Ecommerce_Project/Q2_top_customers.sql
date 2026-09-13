-- Q2: TOP CUSTOMERS ANALYSIS
-- Purpose: Find top customers with order count and spending metrics
-- Finding: All top customers made single orders
-- Date: September 11, 2026

USE mehul_olist_sql;

SELECT 
  o.customer_id,
  COUNT(DISTINCT o.order_id) as order_count,
  SUM(p.payment_value) as total_revenue,
  AVG(p.payment_value) as avg_order_value,
  MAX(o.order_purchase_timestamp) as last_order_date,
  MIN(o.order_purchase_timestamp) as first_order_date
FROM orders o
JOIN order_payments p ON o.order_id = p.order_id
GROUP BY o.customer_id
ORDER BY total_revenue DESC
LIMIT 20;

-- KEY FINDINGS:
-- 1. Top 20 customers all have order_count = 1
-- 2. Revenue range: $3,826 to $13,664 per single order
-- 3. Zero repeat purchases
-- 4. Order dates show purchases spread across 2017-2018

-- BUSINESS INSIGHT:
-- One-time high-value spenders exist but no loyalty
-- Could be bulk orders (restaurants, retailers, corporate buyers?)
-- Need to understand WHY these customers don't repeat

-- RECOMMENDATION:
-- 1. Analyze customer profiles (business vs consumer)
-- 2. Create follow-up campaigns for high-value customers
-- 3. Offer loyalty incentives after first purchase
-- 4. Target these segments with repeat-purchase promotions
