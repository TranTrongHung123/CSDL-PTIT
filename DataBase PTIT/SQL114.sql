SELECT *
FROM Instructor
WHERE SUBSTRING(started_on, 1, 4) < '1990'