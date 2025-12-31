SELECT
    month,
    AVG(price) AS avg_apple_price
FROM MonthlyFruitPrices
WHERE year = 2019
GROUP BY month