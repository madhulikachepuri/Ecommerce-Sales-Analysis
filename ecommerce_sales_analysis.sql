USE ecommerce_analysis;

-- 1. Regional Sales and Profit Analysis
SELECT
    region,
    SUM(total_amount) AS total_sales,
    SUM(profit_margin) AS total_profit
FROM ecommerce_sales
GROUP BY region
ORDER BY total_profit ASC;


-- 2. Category-wise Sales and Profit Analysis
SELECT
    category,
    SUM(total_amount) AS total_sales,
    SUM(profit_margin) AS total_profit
FROM ecommerce_sales
GROUP BY category
ORDER BY total_sales DESC;


-- 3. Discount vs Profitability Analysis
SELECT
    discount,
    SUM(total_amount) AS total_sales,
    SUM(profit_margin) AS total_profit
FROM ecommerce_sales
GROUP BY discount
ORDER BY discount;