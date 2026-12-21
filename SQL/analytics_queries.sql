-- ==========================================
-- CAR DEALERSHIP ANALYTICS
-- SQL ANALYTICS LAYER
-- ==========================================


-- 1. DEALER PERFORMANCE
-- Compare dealers based on units sold and profit

SELECT
    "Dealer ID",
    SUM("Quantity Sold") AS total_units_sold,
    SUM("Profit") AS total_profit
FROM sales_by_model
GROUP BY "Dealer ID"
ORDER BY total_profit DESC;


-- 2. MODEL PERFORMANCE
-- Identify the best-selling and most profitable models

SELECT
    "Model",
    SUM("Quantity Sold") AS units_sold,
    SUM("Profit") AS total_profit
FROM sales_by_model
GROUP BY "Model"
ORDER BY units_sold DESC;


-- 3. MONTHLY SALES & PROFIT
-- Analyze business performance over time

SELECT
    "Year",
    "Month",
    SUM("Quantity Sold") AS units_sold,
    SUM("Profit") AS total_profit
FROM sales_by_model
GROUP BY "Year", "Month"
ORDER BY "Year";


-- 4. DEALER + MODEL PERFORMANCE
-- Understand which models perform best at each dealer

SELECT
    "Dealer ID",
    "Model",
    SUM("Quantity Sold") AS units_sold,
    SUM("Profit") AS total_profit
FROM sales_by_model
GROUP BY "Dealer ID", "Model"
ORDER BY "Dealer ID", total_profit DESC;


-- 5. RECALL IMPACT BY MODEL
-- Identify models with the highest recall impact

SELECT
    "Model",
    COUNT(*) AS recall_events,
    SUM("Units") AS affected_units
FROM recalls
GROUP BY "Model"
ORDER BY affected_units DESC;


-- 6. RECALL IMPACT BY SYSTEM
-- Identify which vehicle systems have the most recalls

SELECT
    "System_Affected",
    COUNT(*) AS recall_events,
    SUM("Units") AS affected_units
FROM recalls
GROUP BY "System_Affected"
ORDER BY affected_units DESC;


-- 7. SALES VS RECALL IMPACT
-- Combine commercial performance with quality indicators

SELECT
    s."Model",
    SUM(s."Quantity Sold") AS units_sold,
    COALESCE(r.recall_events, 0) AS recall_events,
    COALESCE(r.affected_units, 0) AS affected_units
FROM sales_by_model s
LEFT JOIN (
    SELECT
        "Model",
        COUNT(*) AS recall_events,
        SUM("Units") AS affected_units
    FROM recalls
    GROUP BY "Model"
) r
ON s."Model" = r."Model"
GROUP BY
    s."Model",
    r.recall_events,
    r.affected_units
ORDER BY affected_units DESC;


-- 8. CUSTOMER SENTIMENT
-- Understand positive/neutral/negative customer feedback

SELECT
    "Sentiment",
    COUNT(*) AS review_count
FROM sentiment
GROUP BY "Sentiment"
ORDER BY review_count DESC;