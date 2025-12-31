WITH Temp_Table AS (
    SELECT 
        machine_id AS ID,
        MAX(timestamp) - MIN(timestamp) AS VAL
    FROM Activity
    GROUP BY machine_id, process_id 
)
SELECT 
    ID AS machine_id, 
    ROUND(AVG(VAL), 3) AS processing_time
FROM Temp_Table
GROUP BY ID