/*
PROJECT: E-commerce RTO & Seller Performance Analysis
DATASET: Brazilian E-Commerce Public Dataset (Olist)
DATABASE: PostgreSQL

OBJECTIVE:
Analyze failed fulfillment patterns, payment methods,
order values, delivery performance, and seller risk.

NOTE:
Failed fulfillment is defined as canceled or unavailable
orders. This is a proxy, not confirmed RTO.
*/

-- ==========================================
-- 01. ORDER STATUS DISTRIBUTION
-- ==========================================

-- ==========================================
-- 01. ORDER STATUS DISTRIBUTION
-- ==========================================

SELECT
    order_status,
    COUNT(*) AS total_orders,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS percentage
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;


-- ==========================================
-- 02. OVERALL FAILED-FULFILLMENT RATE
-- ==========================================

SELECT
    COUNT(*) AS total_orders,
    COUNT(*) FILTER (WHERE failed_fulfillment = TRUE) AS failed_orders,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE failed_fulfillment = TRUE)
        / COUNT(*), 2
    ) AS failure_rate_pct
FROM orders;


-- ==========================================
-- 03. MONTHLY ORDER VOLUME
-- ==========================================

SELECT
    purchase_month,
    total_orders
FROM monthly_orders
ORDER BY purchase_month;


-- ==========================================
-- 04. FAILURE RATE BY PAYMENT TYPE
-- ==========================================

SELECT
    payment_type,
    total_orders,
    failed_orders,
    failure_rate_pct
FROM payment_analysis
ORDER BY failure_rate_pct DESC;


-- ==========================================
-- 05. FAILURE RATE BY PRICE BAND
-- ==========================================

SELECT
    price_band,
    COUNT(*) AS total_orders,
    COUNT(*) FILTER (WHERE failed_fulfillment = TRUE) AS failed_orders,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE failed_fulfillment = TRUE)
        / COUNT(*), 2
    ) AS failure_rate_pct
FROM order_value_analysis
GROUP BY price_band
ORDER BY
    CASE price_band
        WHEN 'Very Low' THEN 1
        WHEN 'Low' THEN 2
        WHEN 'Medium' THEN 3
        WHEN 'High' THEN 4
        WHEN 'Very High' THEN 5
    END;

-- ==========================================
-- 06. TOP 10 HIGH-RISK SELLERS
-- ==========================================

SELECT
    seller_id,
    seller_city,
    seller_state,
    total_orders,
    failed_orders,
    failure_rate_pct
FROM seller_performance
WHERE total_orders >= 20
ORDER BY failure_rate_pct DESC
LIMIT 10;


-- ==========================================
-- 07. SELLER RISK CATEGORY DISTRIBUTION
-- ==========================================

SELECT
    risk_category,
    COUNT(*) AS total_sellers,
    ROUND(
        100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2
    ) AS seller_percentage
FROM seller_performance
GROUP BY risk_category
ORDER BY total_sellers DESC;


-- ==========================================
-- 08. DELIVERY PERFORMANCE VS CUSTOMER REVIEWS
-- ==========================================

SELECT
    delivery_performance,
    COUNT(*) AS total_records,
    ROUND(AVG(review_score)::numeric, 2) AS avg_review_score,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE review_score <= 2)
        / COUNT(*), 2
    ) AS low_rating_percentage
FROM delivery_review_analysis
GROUP BY delivery_performance
ORDER BY avg_review_score DESC;


-- ==========================================
-- 09. LATE DELIVERY STATISTICS
-- ==========================================

SELECT
    COUNT(*) AS late_delivery_records,
    ROUND(AVG(delivery_delay_days)::numeric, 2) AS avg_delay_days,
    ROUND(MAX(delivery_delay_days)::numeric, 2) AS max_delay_days,
    ROUND(MIN(delivery_delay_days)::numeric, 2) AS min_delay_days
FROM delivery_review_analysis
WHERE delivery_performance = 'Late';


-- ==========================================
-- 10. TOP 10 SELLERS BY ORDER VOLUME
-- ==========================================

SELECT
    seller_id,
    seller_city,
    seller_state,
    total_orders,
    failed_orders,
    failure_rate_pct
FROM seller_performance
ORDER BY total_orders DESC
LIMIT 10;

-- ==========================================
-- 11. SELLER PERFORMANCE BY STATE
-- ==========================================

SELECT
    seller_state,
    COUNT(*) AS total_sellers,
    SUM(total_orders) AS total_seller_orders,
    SUM(failed_orders) AS failed_seller_orders,
    ROUND(
        100.0 * SUM(failed_orders) / NULLIF(SUM(total_orders), 0),
        2
    ) AS failure_rate_pct
FROM seller_performance
GROUP BY seller_state
ORDER BY failure_rate_pct DESC;


-- ==========================================
-- 12. MONTHLY FAILED-FULFILLMENT TREND
-- ==========================================

SELECT
    purchase_month,
    COUNT(*) AS total_orders,
    COUNT(*) FILTER (WHERE failed_fulfillment = TRUE) AS failed_orders,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE failed_fulfillment = TRUE)
        / COUNT(*), 2
    ) AS failure_rate_pct
FROM orders
GROUP BY purchase_month
ORDER BY purchase_month;


-- ==========================================
-- 13. MONTHLY FAILURE RATE (MINIMUM 100 ORDERS)
-- ==========================================

SELECT
    purchase_month,
    COUNT(*) AS total_orders,
    COUNT(*) FILTER (WHERE failed_fulfillment = TRUE) AS failed_orders,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE failed_fulfillment = TRUE)
        / COUNT(*), 2
    ) AS failure_rate_pct
FROM orders
GROUP BY purchase_month
HAVING COUNT(*) >= 100
ORDER BY failure_rate_pct DESC;


-- ==========================================
-- 14. TOP 10 HIGHEST-VALUE FAILED ORDERS
-- ==========================================

SELECT
    order_id,
    order_value,
    freight_value,
    order_status,
    failed_fulfillment
FROM order_value_analysis
WHERE failed_fulfillment = TRUE
ORDER BY order_value DESC
LIMIT 10;


-- ==========================================
-- 15. AVERAGE ORDER VALUE BY ORDER STATUS
-- ==========================================

SELECT
    order_status,
    COUNT(*) AS total_orders,
    ROUND(AVG(order_value)::numeric, 2) AS avg_order_value,
    ROUND(SUM(order_value)::numeric, 2) AS total_order_value
FROM order_value_analysis
GROUP BY order_status
ORDER BY avg_order_value DESC;

-- ==========================================
-- 16. AVERAGE FREIGHT COST BY ORDER STATUS
-- ==========================================

SELECT
    order_status,
    COUNT(*) AS total_orders,
    ROUND(AVG(freight_value)::numeric, 2) AS avg_freight,
    ROUND(AVG(order_value)::numeric, 2) AS avg_order_value
FROM order_value_analysis
GROUP BY order_status
ORDER BY avg_freight DESC;


-- ==========================================
-- 17. FAILURE RATE AND ORDER VALUE BY PRICE BAND
-- ==========================================

SELECT
    price_band,
    COUNT(*) AS total_orders,
    COUNT(*) FILTER (WHERE failed_fulfillment = TRUE) AS failed_orders,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE failed_fulfillment = TRUE)
        / COUNT(*), 2
    ) AS failure_rate_pct,
    ROUND(SUM(order_value)::numeric, 2) AS total_order_value
FROM order_value_analysis
GROUP BY price_band
ORDER BY
    CASE price_band
        WHEN 'Very Low' THEN 1
        WHEN 'Low' THEN 2
        WHEN 'Medium' THEN 3
        WHEN 'High' THEN 4
        WHEN 'Very High' THEN 5
    END;


-- ==========================================
-- 19. OVERALL SELLER FAILURE-RATE BENCHMARK
-- ==========================================

SELECT
    COUNT(*) AS total_sellers,
    SUM(failed_orders) AS failed_seller_orders,
    ROUND(AVG(failure_rate_pct)::numeric, 2) AS avg_seller_failure_rate,
    ROUND(
        100.0 * SUM(failed_orders) / SUM(total_orders),
        2
    ) AS overall_seller_failure_rate
FROM seller_performance;


-- ==========================================
-- 20. SELLERS NEEDING ATTENTION
-- ==========================================

SELECT
    seller_id,
    seller_city,
    seller_state,
    total_orders,
    failed_orders,
    ROUND(failure_rate_pct::numeric, 2) AS failure_rate_pct
FROM seller_performance
WHERE total_orders >= 20
  AND failure_rate_pct > 0.47
ORDER BY failure_rate_pct DESC, total_orders DESC
LIMIT 20;
