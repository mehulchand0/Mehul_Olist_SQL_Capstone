-- Q3: SELLER PERFORMANCE RANKING
-- Purpose: Identify top-performing sellers and their strategies
-- Finding: 3 distinct seller strategies succeed (volume, premium, balanced)
-- Date: September 11, 2026

USE mehul_olist_sql;

WITH seller_performance AS (
  SELECT 
    oi.seller_id,
    COUNT(DISTINCT oi.order_id) as orders_sold,
    COUNT(DISTINCT oi.product_id) as unique_products,
    SUM(oi.price) as total_revenue,
    AVG(oi.price) as avg_product_price,
    COUNT(oi.order_item_id) as total_items_sold
  FROM order_items oi
  GROUP BY oi.seller_id
)
SELECT 
  seller_id,
  orders_sold,
  unique_products,
  total_revenue,
  ROUND(avg_product_price, 2) as avg_product_price,
  total_items_sold,
  ROW_NUMBER() OVER (ORDER BY total_revenue DESC) as seller_rank
FROM seller_performance
ORDER BY total_revenue DESC
LIMIT 20;

-- KEY FINDINGS:
-- 1. Seller #1: 1,132 orders, 95 products, $229K revenue = Volume Strategy
-- 2. Seller #2: 358 orders, 23 products, $222K revenue = Premium Strategy ($543 avg)
-- 3. Seller #3: 1,806 orders, 399 products, $200K revenue = High-Volume Budget ($100 avg)

-- BUSINESS INSIGHTS:
-- Multiple strategies work successfully:
-- - HIGH VOLUME: Many orders at moderate price points
-- - PREMIUM: Fewer orders at high price points
-- - BALANCED: Large product selection, moderate volumes

-- RECOMMENDATION:
-- 1. Segment sellers by strategy type
-- 2. Mentor struggling sellers toward one of these 3 models
-- 3. Provide category recommendations based on seller strategy
-- 4. Reward top performers with higher visibility
