SELECT 
    dealer_region,
    company,
    COUNT(*) AS sales,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (PARTITION BY dealer_region),
        2
    ) AS market_share_pct
FROM car_sales

GROUP BY dealer_region, company

ORDER BY sales DESC, market_share_pct DESC

LIMIT 10;