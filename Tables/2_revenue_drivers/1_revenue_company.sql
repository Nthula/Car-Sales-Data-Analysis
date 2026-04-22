SELECT 
    dealer_region,
    company,
    model,
    '$ ' || SUM(price) AS total_revenue
FROM car_sales

GROUP BY dealer_region, company, model

ORDER BY total_revenue DESC

LIMIT 10;