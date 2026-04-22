SELECT 
    company,
    '$ ' || SUM(price) AS revenue
FROM car_sales

GROUP BY company

ORDER BY revenue DESC

LIMIT 10;