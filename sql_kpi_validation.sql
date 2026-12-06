-- ============================================================================
-- Project: Sales & Profit Margin Executive Dashboard (Power BI + SQL Validation)
-- Author: Asif Ali (github.com/muhammadAsif00001)
-- Purpose: Star-schema KPI reconciliation & discount leakage audit
-- ============================================================================

-- 1. Executive KPI Summary (Reconciles Power BI Top-Level Cards)
SELECT
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(units_sold) AS total_units,
    ROUND(SUM(gross_sales), 2) AS gross_sales_inr,
    ROUND(SUM(gross_sales - net_revenue), 2) AS total_discount_given_inr,
    ROUND(SUM(net_revenue), 2) AS net_revenue_inr,
    ROUND(SUM(cogs), 2) AS total_cogs_inr,
    ROUND(SUM(gross_profit), 2) AS gross_profit_inr,
    ROUND((SUM(gross_profit) / NULLIF(SUM(net_revenue), 0)) * 100, 2) AS gross_margin_pct
FROM retail_sales;

-- 2. Regional Margin & Discount Leakage Diagnostic
SELECT
    region,
    COUNT(order_id) AS order_count,
    ROUND(AVG(discount_rate) * 100, 2) AS avg_discount_pct,
    ROUND(SUM(net_revenue), 2) AS net_revenue_inr,
    ROUND(SUM(gross_profit), 2) AS gross_profit_inr,
    ROUND((SUM(gross_profit) / NULLIF(SUM(net_revenue), 0)) * 100, 2) AS gross_margin_pct,
    ROUND(
        (SUM(gross_profit) / NULLIF(SUM(net_revenue), 0)) * 100
        - AVG((SUM(gross_profit) / NULLIF(SUM(net_revenue), 0)) * 100) OVER (),
        2
    ) AS margin_vs_company_avg_bps
FROM retail_sales
GROUP BY region
ORDER BY gross_margin_pct ASC;

-- 3. Monthly Revenue & Month-over-Month (MoM) Growth Using Window Functions
WITH monthly_perf AS (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m') AS sales_month,
        SUM(net_revenue) AS monthly_revenue,
        SUM(gross_profit) AS monthly_profit
    FROM retail_sales
    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
)
SELECT
    sales_month,
    ROUND(monthly_revenue, 2) AS monthly_revenue,
    ROUND(LAG(monthly_revenue) OVER (ORDER BY sales_month), 2) AS prev_month_revenue,
    ROUND(
        ((monthly_revenue - LAG(monthly_revenue) OVER (ORDER BY sales_month))
        / NULLIF(LAG(monthly_revenue) OVER (ORDER BY sales_month), 0)) * 100,
        2
    ) AS mom_growth_pct,
    ROUND((monthly_profit / NULLIF(monthly_revenue, 0)) * 100, 2) AS monthly_gm_pct
FROM monthly_perf
ORDER BY sales_month;

-- 4. High-Discount Margin Erosion Audit (Discounts > 15%)
SELECT
    category,
    region,
    COUNT(*) AS high_discount_orders,
    ROUND(SUM(gross_sales - net_revenue), 2) AS discount_leakage_inr,
    ROUND(AVG(gross_profit / NULLIF(net_revenue, 0)) * 100, 2) AS realized_margin_pct
FROM retail_sales
WHERE discount_rate > 0.15
GROUP BY category, region
ORDER BY discount_leakage_inr DESC;
