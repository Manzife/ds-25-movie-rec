# Task 1 – Explanation

- Created a PostgreSQL database named `movielens_mvp` and a schema `mlm` to organize the MovieLens dataset.
- Designed five normalized tables following relational best practices:
  - **movies**: stores movie metadata (ID, title, and raw genres).
  - **users**: contains unique user identifiers extracted from the ratings file.
  - **ratings**: stores individual user–movie ratings, enforcing foreign keys to `users` and `movies`.
  - **genres**: list of unique genres extracted from the `movies` file.
  - **movies_genres**: implements the many-to-many relationship between movies and genres.
- Used the `\copy` command to load `movies.csv` and `ratings.csv` efficiently.
- To respect the foreign key constraint on `ratings.user_id`, the ratings were first imported into a **temporary table (`tmp_ratings`)**.  
  From it:
  - distinct users were inserted into `users`, and  
  - all ratings were then inserted into `mlm.ratings`.
- The `raw_genres` column was split using `string_to_array()` and `unnest()` to populate `genres` and `movies_genres`.
- Defined primary and foreign keys to ensure referential integrity.
- Followed normalization principles (1NF–3NF) to avoid redundancy and maintain data consistency.
