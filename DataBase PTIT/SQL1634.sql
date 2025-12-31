SELECT 
    ROUND(
        COUNT(CASE WHEN Gender = 'Female' THEN 1 END) * 100.0 / COUNT(*), 
        2
    ) AS 'Female_Percentage_Sydney(%)'
FROM Vaccinations
WHERE City = 'Sydney';