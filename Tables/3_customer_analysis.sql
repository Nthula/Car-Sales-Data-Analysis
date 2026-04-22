SELECT 
    CASE 
        WHEN annual_income < 50000 THEN 'Low Income'
        WHEN annual_income BETWEEN 50000 AND 100000 THEN 'Middle Income'
        ELSE 'High Income'
    END AS income_group,
    gender,
    COUNT(*) AS total_purchases,
    '$ ' || ROUND(AVG(price), 2) AS avg_price
FROM car_sales

GROUP BY income_group, gender

ORDER BY total_purchases DESC;