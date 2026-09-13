-- Q8: REVENUE CONCENTRATION ANALYSIS (Pareto Principle)
-- Purpose: Determine if revenue is concentrated in few customers (whale dependency)
-- Finding: OPPOSITE of typical pattern - 89% from 98% customers (healthy!)
-- Date: September 11, 2026

USE mehul_olist_sql;

WITH customer_revenue_ranked AS (
  SELECT 
    o.customer_id,
    SUM(p.payment_value) as customer_revenue,
    ROW_NUMBER() OVER (ORDER BY SUM(p.payment_value) DESC) as customer_rank,
    COUNT(*) OVER () as total_customers
  FROM orders o
  JOIN order_payments p ON o.order_id = p.order_id
  GROUP BY o.customer_id
),
revenue_cumulative AS (
  SELECT 
    customer_rank,
    customer_revenue,
    total_customers,
    SUM(customer_revenue) OVER (ORDER BY customer_rank) as cumulative_revenue,
    SUM(customer_revenue) OVER () as total_revenue,
    ROUND(100.0 * customer_rank / total_customers, 2) as percent_of_customers,
    ROUND(100.0 * SUM(customer_revenue) OVER (ORDER BY customer_rank) / SUM(customer_revenue) OVER (), 2) as percent_of_revenue
  FROM customer_revenue_ranked
)
SELECT 
  CASE 
    WHEN customer_rank <= 10 THEN 'Top 10'
    WHEN customer_rank <= 100 THEN 'Top 100'
    WHEN customer_rank <= 1000 THEN 'Top 1000'
    ELSE 'Rest'
  END as customer_segment,
  COUNT(*) as customer_count,
  SUM(customer_revenue) as segment_revenue,
  ROUND(100.0 * SUM(customer_revenue) / (SELECT SUM(customer_revenue) FROM revenue_cumulative), 2) as percent_of_total_revenue
FROM revenue_cumulative
GROUP BY customer_segment
ORDER BY segment_revenue DESC;

-- KEY FINDINGS:
-- HEALTHY DISTRIBUTION (opposite of typical 80/20 rule):
-- 1. Rest (98,440 customers): $14,319,293 revenue = 89.45%
-- 2. Top 1,000 (900 customers): $1,350,164 revenue = 8.43%
-- 3. Top 100 (90 customers): $272,609 revenue = 1.70%
-- 4. Top 10 (10 customers): $66,804 revenue = 0.42%

-- COMPARISON TO INDUSTRY STANDARD (80/20 Rule):
-- TYPICAL E-COMMERCE (High Risk):
--   - 80% of revenue from 20% of customers
--   - Dependent on whale customers
--   - High churn risk
-- OLIST (Low Risk):
--   - 89% revenue from 98% customers (OPPOSITE!)
--   - Every customer has similar value
--   - Low churn risk
--   - Stable, predictable revenue

-- BUSINESS INSIGHTS:
-- ADVANTAGES:
-- - No single customer dependency
-- - Stable revenue base (losing one customer = minimal impact)
-- - Predictable, recurring revenue model
-- - Less vulnerable to economic shocks

-- DISADVANTAGES:
-- - No high-value VIP customers to nurture
-- - Limited upsell opportunities
-- - Growth limited to customer acquisition only
-- - Can't leverage pareto principle for profit maximization

-- RECOMMENDATION:
-- 1. CREATE VIP TIER: Design premium services to create whale customers
-- 2. UPSELL PROGRAM: Increase AOV from $160 to $500+ through bundles
-- 3. LOYALTY: Reward repeat customers with exclusive benefits
-- 4. TARGET: Move 10% of customers to 50% of revenue (better profitability)
-- 5. PREMIUM SERVICES: Offer white-glove service for high-value customers
