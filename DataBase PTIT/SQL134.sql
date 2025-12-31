WITH TopUser AS (
    SELECT u.name AS results
    FROM MovieRating mr
    INNER JOIN Users u
    ON mr.user_id = u.user_id
    GROUP BY u.name
    ORDER BY COUNT(*) DESC, u.name ASC
    LIMIT 1
), 
TopMovie AS (
    SELECT m.title AS results
    FROM MovieRating mr
    INNER JOIN Movies m
    ON mr.movie_id = m.movie_id
    WHERE MONTH(created_at) = 2 AND YEAR(created_at) = 2020
    GROUP BY m.title
    ORDER BY AVG(1.0 * mr.rating) DESC, m.title ASC
    LIMIT 1
)
SELECT * 
FROM TopUser
UNION ALL
SELECT * 
FROM TopMovie