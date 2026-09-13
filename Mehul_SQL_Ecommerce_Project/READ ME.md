# Olist E-Commerce SQL Analytics - Capstone Project

## 🎯 Project Overview

Comprehensive SQL analysis of Olist Brazilian e-commerce platform covering:
- **99,441 orders** analyzed
- **$16+ million** in revenue tracked
- **3,095 sellers** evaluated
- **2016-2018** time period

This capstone project demonstrates advanced SQL skills through real-world business analysis and actionable recommendations.

## 📊 Key Business Insights

| Finding | Impact | Action |
|---------|--------|--------|
| 0% Customer Repeat Rate | CRITICAL | Implement loyalty program |
| São Paulo = 60% of Sellers | HIGH RISK | Geographic expansion needed |
| November Peak Season | OPPORTUNITY | Prepare Q4 stock/marketing |
| Credit Card Dominance (78%) | OPERATIONAL | Optimize payment UX |
| 89% Revenue from 98% Customers | HEALTHY | Stable, diversified base |
| 6+ Products with 100% Cancellation | URGENT | Remove defective SKUs |
| Beverages +248% Growth | OPPORTUNITY | Expand category |
| Top Sellers = 0% Cancellation | POSITIVE | Reward & scale |

## 🎓 Skills Demonstrated

✅ **SQL Proficiency:** JOINs, GROUP BY, HAVING, CASE WHEN, CTEs, Window Functions (ROW_NUMBER, RANK, LAG)
✅ **Data Analysis:** Customer segmentation, trend analysis, geographic concentration
✅ **Business Acumen:** KPI identification, risk assessment, strategic recommendations
✅ **Problem-Solving:** Data quality issues, missing values, pattern discovery
✅ **Communication:** Clear findings, actionable insights, executive summaries

## 📂 Project Structure

```
Mehul_Olist_SQL_Capstone/
├── 01_SQL_Queries/              # All 10 analysis scripts
│   ├── Q1_customer_clv.sql
│   ├── Q2_top_customers.sql
│   ├── Q3_seller_performance.sql
│   ├── Q4_seasonal_trends.sql
│   ├── Q5_category_growth.sql
│   ├── Q6_payment_methods.sql
│   ├── Q7_product_cancellation.sql
│   ├── Q8_revenue_concentration.sql
│   ├── Q9_geographic_distribution.sql
│   └── Q10_seller_quality.sql
├── 02_Results/                  # CSV exports
│   ├── Q1_results.csv
│   ├── Q2_results.csv
│   └── (etc.)
├── 03_Analysis_Report/          # Findings & recommendations
│   ├── EXECUTIVE_SUMMARY.md
│   ├── KEY_FINDINGS.md
│   └── RECOMMENDATIONS.md
└── README.md                    # This file
```

## 🔍 Analysis Questions (Q1-Q10)

### Q1: Customer Lifetime Value Analysis
**Question:** Who are the most valuable customers and what are their characteristics?
**Finding:** All customers are one-time buyers (0% repeat rate) with single purchases
**Key Insight:** Critical business problem - zero customer loyalty
**File:** `01_SQL_Queries/Q1_customer_clv.sql`

### Q2: Top Customer Deep-Dive
**Question:** What do top customers have in common?
**Finding:** Single-order spenders, maximum spend $13,664 per customer
**Key Insight:** High value doesn't mean loyalty - all one-time purchases
**File:** `01_SQL_Queries/Q2_top_customers.sql`

### Q3: Seller Performance Ranking
**Question:** How do sellers perform and what strategies succeed?
**Finding:** 3 successful strategies - high volume ($4,734/seller), premium ($543 avg), balanced
**Key Insight:** Different seller models work; top seller did $229K revenue
**File:** `01_SQL_Queries/Q3_seller_performance.sql`

### Q4: Seasonal Revenue Trends
**Question:** When does Olist generate most revenue?
**Finding:** November 2017 peak at $1,194,882; stable 6.5K-7.2K orders/month average
**Key Insight:** Clear seasonal pattern - holiday shopping drives 30% higher revenue
**File:** `01_SQL_Queries/Q4_seasonal_trends.sql`

### Q5: Product Category Growth Analysis
**Question:** Which categories are growing and which are declining?
**Finding:** Beverages +248% YoY growth, Arts +994%, but one category declining -31%
**Key Insight:** Strong growth in food/beverage/entertainment; need to fix declining category
**File:** `01_SQL_Queries/Q5_category_growth.sql`

### Q6: Payment Method by Category
**Question:** Which payment methods dominate each product category?
**Finding:** Credit card 70-85% in all categories, Boleto 15-25%, Vouchers underutilized
**Key Insight:** Credit card is default; need to investigate voucher adoption
**File:** `01_SQL_Queries/Q6_payment_methods.sql`

### Q7: Product Quality & Cancellation
**Question:** Which products have quality issues?
**Finding:** 6+ products with 100% cancellation rate; multiple products with 80%+ cancellation
**Key Insight:** Urgent need to remove defective products and fix supply chain
**File:** `01_SQL_Queries/Q7_product_cancellation.sql`

### Q8: Revenue Concentration (Pareto Analysis)
**Question:** Is revenue concentrated in few customers (whale dependency)?
**Finding:** Healthy distribution - 89% of revenue from 98% of customers (opposite of 80/20 rule)
**Key Insight:** No whale dependency = stable but limited growth potential from upselling
**File:** `01_SQL_Queries/Q8_revenue_concentration.sql`

### Q9: Geographic Risk Assessment
**Question:** Are sellers geographically concentrated?
**Finding:** São Paulo = 60% of sellers + 55% of revenue; severe regional dependency
**Key Insight:** HIGH RISK - platform vulnerable to SP economic downturn
**File:** `01_SQL_Queries/Q9_geographic_distribution.sql`

### Q10: Seller Quality & Reliability
**Question:** Which sellers deliver best customer experience?
**Finding:** Top 20 sellers have 0-1 cancellations; delivery rate 130-208% (multiple items per order)
**Key Insight:** Quality sellers visible and identifiable - opportunity for reputation system
**File:** `01_SQL_Queries/Q10_seller_quality.sql`

## 💡 8 Major Business Recommendations

### 1. Implement Comprehensive Loyalty Program
**Problem:** 0% customer repeat rate - every customer is one-time buyer
**Solution:** 
- Email follow-up campaigns (Day 7, 30, 90 post-purchase)
- Loyalty points system with tiered rewards
- Exclusive discounts for repeat purchases
- Personalized product recommendations
**Expected Impact:** Convert even 10% to repeat customers = 2x revenue potential

### 2. Prepare for Q4 Peak Season (Oct-Dec)
**Problem:** November shows 30% higher revenue but platform may be unprepared
**Solution:**
- Stock inventory aggressively in September
- Launch marketing campaigns in July-August
- Hire seasonal logistics staff in September
- Negotiate supplier deals for volume discounts
**Expected Impact:** Maximize Q4 revenue capture, reduce stockouts

### 3. Expand Seller Base Outside São Paulo
**Problem:** 60% of sellers concentrated in SP = high geographic risk
**Solution:**
- Regional recruitment campaigns in underserved states (PE, BA, MA)
- Offer incentives (waived fees, training) to new regional sellers
- Build logistics partnerships in growing regions
- Target: Reduce SP to 40% within 24 months
**Expected Impact:** Reduce risk, enable growth beyond saturated SP market

### 4. Audit & Remove Problem Products Immediately
**Problem:** 6+ products with 100% cancellation rate; dozens with 80%+ cancellation
**Solution:**
- Remove 100% cancel-rate products from inventory today
- Investigate 80%+ cancel-rate products (quality issue? stock issue?)
- Implement product quality checks before listing
- Work with sellers to improve fulfillment
**Expected Impact:** Improve 97% delivery rate even higher, reduce customer frustration

### 5. Create Premium VIP Customer Tier
**Problem:** Healthy revenue distribution but limited upsell opportunity
**Solution:**
- Design premium product bundles (target $500+ AOV vs current $160)
- Offer white-glove customer service for VIP tier
- Exclusive early access to new products
- Monthly gift/surprise element
**Expected Impact:** Move 10% of customers to VIP = 50% of revenue potential

### 6. Optimize Payment Strategy by Category
**Problem:** Underutilized payment methods; vouchers only 2% adoption
**Solution:**
- Credit card: Promote 12-24 month installment plans for expensive items
- Boleto: Push in specific categories (agricultural: $906 avg, construction: $208 avg)
- Vouchers: Investigate why adoption is low (lack of awareness? unfavorable terms?)
- Add new payment methods (PIX for tech-savvy customers)
**Expected Impact:** Increase conversion rate, reduce cart abandonment

### 7. Implement Seller Quality Reputation System
**Problem:** Customers can't easily identify reliable sellers
**Solution:**
- "Trusted Seller" badge for 100% delivery rate
- Seller rating system visible in search results
- Bonus commission (2-5%) for perfect orders
- Public leaderboard of top sellers
- Support program to help struggling sellers improve
**Expected Impact:** Incentivize quality, build customer trust, improve platform reputation

### 8. Invest in High-Growth Categories
**Problem:** Opportunity being missed in fast-growing categories
**Solution:**
- Beverages (+248% YoY): Expand inventory, recruit specialty sellers
- Food (+135% YoY): Partner with regional suppliers
- Audio (+88% YoY): Market electronics bundle deals
- Arts (+994% growth): Highlight artisan products
**Expected Impact:** Capitalize on trends, diversify revenue, increase market share

## 📊 Key Metrics Summary

| Metric | Value | Benchmark |
|--------|-------|-----------|
| Total Revenue | $16,008,872.12 | Growing YoY |
| Total Orders | 99,441 | Stable volume |
| Unique Customers | 99,441 | 1:1 ratio (no repeats) |
| Repeat Customer Rate | 0% | ❌ Industry avg 30-50% |
| Average Order Value | $160.99 | Room to grow |
| Customer Lifetime Value | $160.99 | Limited (one purchase) |
| Unique Sellers | 3,095 | Healthy ecosystem |
| Peak Month Revenue | $1,194,882 (Nov 2017) | Seasonal pattern |
| Delivery Rate | 97% | Excellent |
| Top Seller Revenue | $229,472.63 | Strong performers exist |
| São Paulo Dependency | 60% | HIGH RISK |
| Credit Card Usage | 78% | Industry standard |

## 🛠️ Technical Stack

**Database:** MySQL (Olist Brazilian E-Commerce Dataset)
**Platform:** MySQL Workbench
**Languages:** SQL
**Key Concepts:** 
- INNER JOIN, LEFT JOIN, multiple JOINs
- GROUP BY, HAVING
- CASE WHEN (data transformation)
- CTEs (WITH clause)
- Window Functions (ROW_NUMBER, RANK, LAG)
- Aggregations (SUM, COUNT, AVG)
- Date functions (DATE_FORMAT)

## 📈 Analysis Methodology

1. **Data Exploration:** Understanding table structure, relationships, data quality
2. **Customer Analysis:** CLV, segmentation, repeat rates
3. **Seller Analysis:** Performance ranking, geographic distribution, quality metrics
4. **Product Analysis:** Category trends, cancellation rates, growth patterns
5. **Financial Analysis:** Revenue concentration, payment methods, seasonal patterns
6. **Risk Assessment:** Geographic concentration, product quality issues, customer loyalty gaps
7. **Recommendations:** Actionable strategies based on data findings

## 🎓 Learning Timeline

- **Days 1-6:** SQL Foundation (SELECT, JOINs, GROUP BY, aggregations)
- **Days 7-8:** Advanced JOINs (LEFT, RIGHT, multiple)
- **Days 9-10:** CTEs, Window Functions, Subqueries
- **Day 11:** Capstone Project (Q1-Q10 analysis)

## 💼 Portfolio Value

This project demonstrates:
- ✅ Real-world SQL analysis (not toy datasets)
- ✅ Business problem-solving mindset
- ✅ Data-driven recommendations
- ✅ Technical SQL skills (advanced concepts)
- ✅ Communication of complex findings
- ✅ Risk identification and mitigation strategies

Perfect for showcasing to:
- Data Analyst job interviews
- Business Intelligence roles
- SQL consultant positions
- Freelance data analysis projects

## 📞 Next Steps

1. **Run the queries** in MySQL Workbench against Olist database
2. **Export results** to CSV for presentations
3. **Share findings** with stakeholders
4. **Implement recommendations** starting with loyalty program
5. **Monitor KPIs** monthly to track progress

## 📝 Author

**Mehul** - SQL Data Analyst (In Training)
**Completion Date:** September 11, 2026
**Project Duration:** 11 days intensive learning + capstone

---

**Questions? Insights? Let's discuss data-driven strategy!** 🚀
