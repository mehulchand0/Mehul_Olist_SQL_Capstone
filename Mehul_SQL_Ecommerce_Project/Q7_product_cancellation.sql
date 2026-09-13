-- Q7: PRODUCT CANCELLATION & QUALITY ISSUES
-- Purpose: Identify products with high cancellation rates
-- Finding: 6+ products with 100% cancellation rate (immediate removal needed)
-- Date: September 11, 2026

USE mehul_olist_sql;

WITH product_status AS (
  SELECT 
    COALESCE(p.product_category_name, 'Uncategorized') as category,
    oi.product_id,
    o.order_status,
    COUNT(*) as count
  FROM order_items oi
  JOIN orders o ON oi.order_id = o.order_id
  JOIN products p ON oi.product_id = p.product_id
  GROUP BY COALESCE(p.product_category_name, 'Uncategorized'), oi.product_id, o.order_status
)
SELECT 
  category,
  product_id,
  SUM(CASE WHEN order_status = 'delivered' THEN count ELSE 0 END) as delivered,
  SUM(CASE WHEN order_status = 'canceled' THEN count ELSE 0 END) as canceled,
  SUM(CASE WHEN order_status IN ('unavailable','invoiced','processing','created','approved') THEN count ELSE 0 END) as other_status,
  ROUND(100.0 * SUM(CASE WHEN order_status = 'canceled' THEN count ELSE 0 END) / SUM(count), 2) as cancel_rate_percent
FROM product_status
GROUP BY category, product_id
HAVING SUM(CASE WHEN order_status = 'canceled' THEN count ELSE 0 END) > 0
ORDER BY canceled DESC
LIMIT 30;

-- KEY FINDINGS:
-- CRITICAL PROBLEMS (100% Cancellation):
-- 1. ferramentas_jardim product: 6 orders, 100% canceled (REMOVE NOW!)
-- 2. moveis_decoracao product: 6 orders, 100% canceled (REMOVE NOW!)
-- 3. automotivo product: 5 orders, 100% canceled (REMOVE NOW!)
-- 4. bebes product: 5 orders, 100% canceled (REMOVE NOW!)
-- 5. eletronicos product: 5 orders, 100% canceled (REMOVE NOW!)
-- 6. construcao_ferramentas product: 4 orders, 100% canceled (REMOVE NOW!)

-- HIGH RISK (80%+ Cancellation):
-- - consoles_games: 83.33% cancellation
-- - informatica_acessorios: 83.33% cancellation

-- BUSINESS INSIGHTS:
-- - Products with 100% cancellation are completely broken (quality/stock issues)
-- - Multiple categories affected (furniture, tools, electronics, babies)
-- - Suggests systemic quality or supply chain problem
-- - 97% overall delivery rate masks these problem products

-- RECOMMENDATION:
-- 1. IMMEDIATE: Remove all 100% cancel-rate products TODAY
-- 2. INVESTIGATE: Why are these products failing?
--    - Quality issues from seller?
--    - Stock management problems?
--    - Supplier relationship issues?
-- 3. FIX: Work with sellers to resolve 80%+ cancel-rate products
-- 4. MONITOR: Track cancellation rates by seller/category
-- 5. PREVENT: Add quality checks before new products go live
