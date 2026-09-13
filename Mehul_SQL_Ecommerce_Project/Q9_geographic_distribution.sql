-- Q9: SELLER GEOGRAPHIC DISTRIBUTION
-- Purpose: Identify regional concentration and diversification risks
-- Finding: São Paulo = 60% of sellers + 55% of revenue (HIGH RISK)
-- Date: September 11, 2026

USE mehul_olist_sql;

SELECT 
  s.seller_state,
  COUNT(DISTINCT s.seller_id) as seller_count,
  COUNT(DISTINCT oi.order_id) as orders_fulfilled,
  SUM(oi.price) as total_revenue,
  ROUND(SUM(oi.price) / COUNT(DISTINCT s.seller_id), 2) as revenue_per_seller,
  ROUND(100.0 * COUNT(DISTINCT s.seller_id) / SUM(COUNT(DISTINCT s.seller_id)) OVER (), 2) as percent_of_sellers,
  ROUND(100.0 * SUM(oi.price) / SUM(SUM(oi.price)) OVER (), 2) as percent_of_revenue
FROM sellers s
LEFT JOIN order_items oi ON s.seller_id = oi.seller_id
GROUP BY s.seller_state
ORDER BY total_revenue DESC;

-- KEY FINDINGS:
-- GEOGRAPHIC CONCENTRATION - CRITICAL:
-- 1. São Paulo (SP): 1,849 sellers (59.74%), $8,753,396 revenue (54.67%)
-- 2. Paraná (PR): 349 sellers (11.28%), $1,261,887 revenue (7.88%)
-- 3. Minas Gerais (MG): 244 sellers (7.88%), $1,011,564 revenue (6.32%)
-- 4. Rio de Janeiro (RJ): 171 sellers (5.53%), $843,984 revenue (5.27%)
-- 5. Santa Catarina (SC): 190 sellers (6.14%), $632,426 revenue (3.95%)

-- UNDERSERVED REGIONS:
-- - Pernambuco (PE): 9 sellers (0.29%), $91,493 revenue (0.57%)
-- - Bahia (BA): 19 sellers (0.61%), $285,561 revenue (1.78%)
-- - Maranhão (MA): 1 seller (0.03%), $36,408 revenue (0.23%)
-- - Ceará (CE): 13 sellers (0.42%), $20,240 revenue (0.13%)

-- BUSINESS INSIGHTS:
-- RISKS - HIGH CONCENTRATION:
-- 1. Economic Dependency: If SP economy fails, platform collapses
-- 2. Supply Chain Risk: Logistics issues in SP affect 60% of operations
-- 3. Market Saturation: SP sellers competing heavily (price wars)
-- 4. Growth Bottleneck: Can't grow much beyond SP saturation

-- OPPORTUNITIES - UNDERSERVED:
-- 1. PE, BA have large populations but minimal sellers
-- 2. Expansion potential: Regional recruiting would diversify risk
-- 3. Market Gaps: Local sellers could tap regional demand

-- RECOMMENDATION:
-- 1. STRATEGIC GOAL: Reduce SP from 60% → 40% within 24 months
-- 2. RECRUIT: Launch seller recruitment campaigns in PE, BA, MA, CE
-- 3. INCENTIVIZE: Offer waived seller fees for sellers in underserved states
-- 4. LOGISTICS: Build fulfillment partnerships in growing regions
-- 5. MARKETING: Highlight local sellers to regional customers
-- 6. TRAINING: Provide seller support in Portuguese-speaking regions
-- 7. MONITOR: Track geographic expansion metrics monthly
