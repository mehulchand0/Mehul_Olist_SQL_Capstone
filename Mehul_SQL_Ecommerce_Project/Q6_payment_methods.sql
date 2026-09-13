-- Q6: PAYMENT METHOD ANALYSIS BY CATEGORY
-- Purpose: Understand payment preferences by product category
-- Finding: Credit card dominates (70-85%); Vouchers underutilized
-- Date: September 11, 2026

USE mehul_olist_sql;

WITH payment_by_category AS (
  SELECT 
    COALESCE(p.product_category_name, 'Uncategorized') as category,
    op.payment_type,
    COUNT(DISTINCT o.order_id) as order_count,
    SUM(op.payment_value) as total_revenue,
    ROUND(AVG(op.payment_value), 2) as avg_order_value
  FROM orders o
  JOIN order_payments op ON o.order_id = op.order_id
  JOIN order_items oi ON o.order_id = oi.order_id
  JOIN products p ON oi.product_id = p.product_id
  GROUP BY COALESCE(p.product_category_name, 'Uncategorized'), op.payment_type
)
SELECT 
  category,
  payment_type,
  order_count,
  ROUND(total_revenue, 2) as total_revenue,
  avg_order_value,
  ROUND(100.0 * order_count / SUM(order_count) OVER (PARTITION BY category), 2) as percent_of_category
FROM payment_by_category
ORDER BY category, total_revenue DESC;

-- KEY FINDINGS:
-- PAYMENT METHOD DOMINANCE:
-- 1. Credit Card: 70-85% in all categories (default method)
-- 2. Boleto: 15-25% (Brazilian local payment)
-- 3. Voucher: 1-5% (UNDERUTILIZED)
-- 4. Debit Card: <2% (rarely used)

-- CATEGORY SPECIFIC PATTERNS:
-- - PCs: Credit card $1,320 avg (premium items, credit only)
-- - Watches: Credit card $240 avg (luxury items prefer credit)
-- - Beauty: Credit card $175 avg (impulse purchases)
-- - Agriculture: Boleto $907 avg (business payment preference)
-- - Construction: Mixed payment methods

-- BUSINESS INSIGHTS:
-- - Credit card is clear preference but lacks diversity
-- - Boleto has niche strength in B2B categories
-- - Voucher adoption is critically low (only 2%)
-- - No debit card adoption suggests payment option missing

-- RECOMMENDATION:
-- 1. CREDIT CARD: Promote installment plans (12-24 months for high-ticket items)
-- 2. BOLETO: Target B2B categories (agriculture, construction, business supplies)
-- 3. VOUCHERS: Investigate why so low (lack of awareness? unfavorable terms?)
-- 4. NEW METHODS: Add PIX (instant payment) for tech-savvy customers
-- 5. CHECKOUT: Optimize credit card flow (primary method)
