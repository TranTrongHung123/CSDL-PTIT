WITH Temp_Table AS (
    SELECT managerId, COUNT(*) AS cntManager
    FROM Employee
    GROUP BY managerId
    HAVING COUNT(*) >= 5
)
SELECT e.name
FROM Employee e JOIN Temp_Table t
ON e.id = t.managerId