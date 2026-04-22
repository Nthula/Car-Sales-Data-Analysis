SELECT 
    engine,
    transmission,
    body_style,
    COUNT(*) AS sales,
    '$ ' || ROUND(AVG(price), 2) AS avg_price
FROM car_sales

GROUP BY engine, transmission, body_style

ORDER BY sales DESC;