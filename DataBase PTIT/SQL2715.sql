WITH CTE AS (
    SELECT fa.id AS id, COUNT(rg.amount) AS cnt
    FROM research_grant rg
    JOIN faculty fa
    ON rg.faculty_id = fa.id
    JOIN department de
    ON fa.department_id = de.id
    WHERE de.name = 'College of Engineering'
    GROUP BY fa.id
)
SELECT AVG(cnt) AS 'AVG(rg.count)'
FROM CTE