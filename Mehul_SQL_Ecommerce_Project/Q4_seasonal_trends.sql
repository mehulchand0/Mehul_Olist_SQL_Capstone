-- Q4: SEASONAL REVENUE TRENDS
-- Purpose: Identify revenue patterns by month
-- Finding: Clear seasonal pattern with November peak ($1.2M)
-- Date: September 11, 2026

USE mehul_olist_sql;

WITH monthly_revenue AS (
  SELECT 
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') as month,
    COUNT(DISTINCT o.order_id) as order_count,
    COUNT(DISTINCT o.customer_id) as unique_customers,
    SUM(p.payment_value) as total_revenue,
    ROUND(AVG(p.payment_value), 2) as avg_order_value
  FROM orders o
  JOIN order_payments p ON o.order_id = p.order_id
  GROUP BY DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m')
)
SELECT 
  month,
  order_count,
  unique_customers,
  ROUND(total_revenue, 2) as total_revenue,
  avg_order_value,
  ROW_NUMBER() OVER (ORDER BY total_revenue DESC) as revenue_rank
FROM monthly_revenue
ORDER BY month DESC;

-- KEY FINDINGS:
-- 1. PEAK MONTH: November 2017 with $1,194,882 revenue (7,544 orders)
-- 2. Strong months: Mar-May, Jul-Nov ($1M+ revenue)
-- 3. Weak months: Jan-Feb, Jun ($500K-800K revenue)
-- 4. Consistent volume: 6,000-7,500 orders per month (typical)
-- 5. Average order value stable at $145-$165 (no seasonal variation in AOV)

-- BUSINESS INSIGHTS:
-- - Clear seasonal pattern with holiday season peak
-- - Q4 (Oct-Dec) is critical revenue driver
-- - Q1-Q2 show post-holiday slump
-- - Growth trend: 2017 → 2018 shows YoY growth

-- RECOMMENDATION:
-- 1. PREPARE FOR Q4: Start inventory buildup in August
-- 2. MARKETING: Launch campaigns in July-August to drive Q4 sales
-- 3. STAFFING: Hire seasonal logistics/customer service in September
-- 4. SUPPLIER DEALS: Negotiate volume discounts for Q4 stock
-- 5. FORECAST: Budget for 30% higher revenue in November
