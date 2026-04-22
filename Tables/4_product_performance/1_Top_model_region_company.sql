SELECT dealer_region,
    company,
    model,
    total_sales
FROM (
        SELECT dealer_region,
            company,
            model,
            COUNT(*) AS total_sales,
            RANK() OVER (
                PARTITION BY dealer_region,
                company
                ORDER BY COUNT(*) DESC
            ) AS rnk
        FROM car_sales
        GROUP BY dealer_region,
            company,
            model
    ) ranked
WHERE rnk = 1
ORDER BY total_sales DESC
LIMIT 10;