-- Q5: PRODUCT CATEGORY GROWTH ANALYSIS
-- Purpose: Identify growing vs declining categories year-over-year
-- Finding: Beverages +248%, Arts +994% growth; one category declining -31%
-- Date: September 11, 2026

USE mehul_olist_sql;

WITH category_trends AS (
  SELECT 
    COALESCE(p.product_category_name, 'Uncategorized') as category,
    DATE_FORMAT(o.order_purchase_timestamp, '%Y') as year,
    COUNT(DISTINCT o.order_id) as orders,
    SUM(oi.price) as revenue
  FROM orders o
  JOIN order_items oi ON o.order_id = oi.order_id
  JOIN products p ON oi.product_id = p.product_id
  GROUP BY COALESCE(p.product_category_name, 'Uncategorized'), 
           DATE_FORMAT(o.order_purchase_timestamp, '%Y')
)
SELECT 
  category,
  year,
  orders,
  ROUND(revenue, 2) as revenue,
  LAG(revenue) OVER (PARTITION BY category ORDER BY year) as prev_year_revenue,
  ROUND(((revenue - LAG(revenue) OVER (PARTITION BY category ORDER BY year)) / 
         LAG(revenue) OVER (PARTITION BY category ORDER BY year) * 100), 2) as yoy_growth_percent
FROM category_trends
ORDER BY category, year DESC;

-- KEY FINDINGS:
-- GROWTH CATEGORIES (2018 vs 2017):
-- 1. artes_e_artesanato: +994% (small but explosive)
-- 2. bebidas (beverages): +248% (strong growth)
-- 3. alimentos (food): +135% (solid growth)
-- 4. audio: +88% (electronics expanding)
-- 5. beleza_saude (beauty): +60% (steady performer)
-- 6. automotivo (automotive): +43% (solid)

-- DECLINING CATEGORIES:
-- 1. Category 1 (uncategorized): -31% (INVESTIGATE!)

-- BUSINESS INSIGHTS:
-- - Food & Beverage category booming (+248%)
-- - Entertainment (arts, audio) growing rapidly
-- - Beauty & Health steady growth (core category)
-- - One major category declining (urgent investigation needed)

-- RECOMMENDATION:
-- 1. INVEST: Expand beverage, food, audio inventory
-- 2. MARKET: Highlight fast-growing categories
-- 3. INVESTIGATE: Why is Category 1 declining?
-- 4. RECRUIT: Find more sellers in growth categories
-- 5. STOCK: Shift inventory from declining to growing categories
