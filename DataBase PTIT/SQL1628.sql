SELECT
    favorite_genre,
    COUNT(*) as genre_count
FROM users
GROUP BY favorite_genre;