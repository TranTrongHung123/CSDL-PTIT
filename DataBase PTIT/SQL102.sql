WITH Temp_Table AS (
    SELECT 
        id AS ID,
        recordDate AS RecordDate,
        temperature AS Temperature,
        LAG(recordDate) OVER (ORDER BY recordDate) AS Prev_Date,
        LAG(temperature) OVER (ORDER BY recordDate) AS Prev_Tempe
    FROM Weather
)
SELECT ID AS id
FROM Temp_Table
WHERE temperature > Prev_Tempe AND DATEDIFF(DAY, Prev_Date, RecordDate) = 1