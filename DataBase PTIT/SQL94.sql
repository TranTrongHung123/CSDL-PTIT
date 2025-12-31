WITH Temp_Table AS (
    SELECT
        num AS Num,
        LAG(num) OVER(ORDER BY id) AS Prv,
        LEAD(num) OVER(ORDER BY id) AS Nxt
    FROM Logs
)
SELECT DISTINCT Num AS ConsecutiveNums
FROM Temp_Table
WHERE Num = Prv AND Num = Nxt