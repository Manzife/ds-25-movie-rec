# ########################### First #################################
# OUTPUT First query analysis
# Query
SELECT 'movies' AS table_name, COUNT(*) AS n_records FROM mlm.movies
UNION ALL
SELECT 'ratings', COUNT(*) FROM mlm.ratings
UNION ALL
SELECT 'users', COUNT(*) FROM mlm.users
UNION ALL
SELECT 'genres', COUNT(*) FROM mlm.genres
UNION ALL
SELECT 'movies_genres', COUNT(*) FROM mlm.movies_genres;
# Output
  table_name   | n_records 
---------------+-----------
 movies        |      9742
 ratings       |    100836
 users         |       610
 genres        |        20
 movies_genres |     22084
(5 rows)

# ########################### Second #################################
# OUTPUT Second query analysis
# Query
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
# Output
title                                                                           | n_ratings | avg_rating 
--------------------------------------------------------------------------------+-----------+------------
 Forrest Gump (1994)                                                            |       329 |       4.16
 Shawshank Redemption, The (1994)                                               |       317 |       4.43
 Pulp Fiction (1994)                                                            |       307 |       4.20
 Silence of the Lambs, The (1991)                                               |       279 |       4.16
 Matrix, The (1999)                                                             |       278 |       4.19
 Star Wars: Episode IV - A New Hope (1977)                                      |       251 |       4.23
 Jurassic Park (1993)                                                           |       238 |       3.75
 Braveheart (1995)                                                              |       237 |       4.03
 Terminator 2: Judgment Day (1991)                                              |       224 |       3.97
 Schindler's List (1993) 

# ########################### Third #################################
# OUTPUT Third query analysis 
# Query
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
# Output
       genre        | n_movies 
--------------------+----------
 Drama              |     4361
 Comedy             |     3756
 Thriller           |     1894
 Action             |     1828
 Romance            |     1596
 Adventure          |     1263
 Crime              |     1199
 Sci-Fi             |      980
 Horror             |      978
 Fantasy            |      779
 Children           |      664
 Animation          |      611
 Mystery            |      573
 Documentary        |      440
 War                |      382
 Musical            |      334
 Western            |      167
 IMAX               |      158
 Film-Noir          |       87
 (no genres listed) |       34