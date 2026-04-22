WITH base AS (
    SELECT 
        price,
        annual_income,
        COUNT(*) OVER (PARTITION BY price) AS demand
    FROM car_sales
),
price_segments AS (
    SELECT 
        price,
        demand,
        CASE 
            WHEN price < 20000 THEN 'Low'
            WHEN price BETWEEN 20000 AND 50000 THEN 'Mid'
            ELSE 'High'
        END AS price_segment,
        annual_income
    FROM base
)
SELECT 
    price_segment,
    COUNT(*) AS total_sales,
    '$ ' || ROUND(AVG(price), 2) AS avg_price,
    '$ ' || ROUND(AVG(annual_income), 2) AS avg_income,
    '$ ' || ROUND(SUM(demand) / COUNT(DISTINCT price), 2) AS avg_demand_per_price
FROM price_segments
GROUP BY price_segment
ORDER BY avg_price;