-- Query 1: record counts
SELECT 'movies' AS table_name, COUNT(*) AS n_records FROM mlm.movies
UNION ALL
SELECT 'ratings', COUNT(*) FROM mlm.ratings
UNION ALL
SELECT 'users', COUNT(*) FROM mlm.users
UNION ALL
SELECT 'genres', COUNT(*) FROM mlm.genres
UNION ALL
SELECT 'movies_genres', COUNT(*) FROM mlm.movies_genres;

-- Query 2: 20 most popular movies (min 100 ratings - 
-- As I'm the partial dataset, I'm using 100, otherwise the return would be nothing
-- BUT ALSO THIS MIN in this case is üsesless because we don't need to )
SELECT
    m.title,
    COUNT(r.rating) AS n_ratings,
    ROUND(AVG(r.rating), 2) AS avg_rating
FROM mlm.movies m
LEFT JOIN mlm.ratings r ON m.movie_id = r.movie_id
GROUP BY m.title
HAVING COUNT(r.rating) >= 100
ORDER BY n_ratings DESC, avg_rating DESC
LIMIT 20;

-- Query 3: most frequent genres -- Here we could've added a Limit to 20 also
SELECT
    g.name AS genre,
    COUNT(mg.movie_id) AS n_movies
FROM mlm.genres g
LEFT JOIN mlm.movies_genres mg ON g.genre_id = mg.genre_id
GROUP BY g.name
ORDER BY n_movies DESC;
