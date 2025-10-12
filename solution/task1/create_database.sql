CREATE SCHEMA IF NOT EXISTS mlm;
SET search_path = mlm, public;

CREATE TABLE IF NOT EXISTS movies (
  movie_id INTEGER PRIMARY KEY,
  title TEXT NOT NULL,
  raw_genres TEXT
);

CREATE TABLE IF NOT EXISTS users (
  user_id INTEGER PRIMARY KEY
);

CREATE TABLE IF NOT EXISTS ratings (
  rating_id BIGSERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
  movie_id INTEGER NOT NULL REFERENCES movies(movie_id) ON DELETE CASCADE,
  rating NUMERIC(2,1) NOT NULL CHECK (rating >= 0 AND rating <= 5),
  raw_timestamp BIGINT
);

CREATE TABLE IF NOT EXISTS genres (
  genre_id SERIAL PRIMARY KEY,
  name TEXT NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS movies_genres (
  movie_id INTEGER NOT NULL REFERENCES movies(movie_id) ON DELETE CASCADE,
  genre_id INTEGER NOT NULL REFERENCES genres(genre_id) ON DELETE CASCADE,
  PRIMARY KEY (movie_id, genre_id)
);

-- Load data -- Here I loaded it from my local PATH
\copy mlm.movies(movie_id, title, raw_genres)
FROM '/Users/felipe/Documents/BSE/Term-1/data-management/HW1/homework-1-Manzife/homework1/movies.csv'
CSV HEADER;

-- For the ratings data, we couldn't directly use \copy into the main table
-- because the 'ratings' table has a foreign key constraint referencing 'users'.
-- Since the users table must exist before ratings can be inserted, we first
-- load the data into a temporary table ('tmp_ratings').
-- From there, we:
--   1. Extract distinct user IDs and insert them into 'mlm.users'
--   2. Insert all ratings into 'mlm.ratings'

CREATE TEMP TABLE tmp_ratings (
  user_id INTEGER,
  movie_id INTEGER,
  rating NUMERIC(2,1),
  raw_timestamp BIGINT
);

\copy tmp_ratings FROM '/Users/felipe/Documents/BSE/Term-1/data-management/HW1/homework-1-Manzife/homework1/ratings.csv' CSV HEADER;

INSERT INTO mlm.users(user_id)
SELECT DISTINCT user_id FROM tmp_ratings
ON CONFLICT (user_id) DO NOTHING;

INSERT INTO mlm.ratings(user_id, movie_id, rating, raw_timestamp)
SELECT user_id, movie_id, rating, raw_timestamp
FROM tmp_ratings;

INSERT INTO mlm.genres(name)
SELECT DISTINCT unnest(string_to_array(raw_genres, '|')) AS genre_name
FROM mlm.movies
WHERE raw_genres IS NOT NULL
ON CONFLICT (name) DO NOTHING;

INSERT INTO mlm.movies_genres(movie_id, genre_id)
SELECT m.movie_id, g.genre_id
FROM mlm.movies m
JOIN (
  SELECT movie_id, unnest(string_to_array(raw_genres, '|')) AS genre_name
  FROM mlm.movies
) mg ON mg.movie_id = m.movie_id
JOIN mlm.genres g ON g.name = mg.genre_name
ON CONFLICT (movie_id, genre_id) DO NOTHING;