-- ============================================================
-- Movie Analytics with SQL
-- File: 03_import_data.sql
--
-- This script imports all CSV files into the database.
-- Update the file paths before running the script.
-- ============================================================


-- ============================================================
-- Import movies
-- ============================================================

LOAD DATA LOCAL INFILE 'D:/Movie-Analytics-with-SQL/Dataset/movies.csv'
INTO TABLE movies
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(movie_id, title, release_year, runtime_minutes, budget, revenue,
 language, country, director, production_company);


-- ============================================================
-- Import ratings
-- ============================================================

LOAD DATA LOCAL INFILE 'D:/Movie-Analytics-with-SQL/Dataset/ratings.csv'
INTO TABLE ratings
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(rating_id, movie_id, imdb_rating, metascore, vote_count);


-- ============================================================
-- Import genres
-- ============================================================

LOAD DATA LOCAL INFILE 'D:/Movie-Analytics-with-SQL/Dataset/genres.csv'
INTO TABLE genres
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(genre_id, genre_name);


-- ============================================================
-- Import movie genres
-- ============================================================

LOAD DATA LOCAL INFILE 'D:/Movie-Analytics-with-SQL/Dataset/movie_genres.csv'
INTO TABLE movie_genres
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(movie_id, genre_id);


-- ============================================================
-- Import actors
-- ============================================================

LOAD DATA LOCAL INFILE 'D:/Movie-Analytics-with-SQL/Dataset/actors.csv'
INTO TABLE actors
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(actor_id, actor_name, gender, birth_year, nationality);


-- ============================================================
-- Import movie actors
-- ============================================================

LOAD DATA LOCAL INFILE 'D:/Movie-Analytics-with-SQL/Dataset/movie_actors.csv'
INTO TABLE movie_actors
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(movie_id, actor_id, role_name);


-- ============================================================
-- Verify imported data
-- ============================================================

SELECT 'movies' AS table_name, COUNT(*) AS total_rows
FROM movies

UNION ALL

SELECT 'ratings', COUNT(*)
FROM ratings

UNION ALL

SELECT 'genres', COUNT(*)
FROM genres

UNION ALL

SELECT 'movie_genres', COUNT(*)
FROM movie_genres

UNION ALL

SELECT 'actors', COUNT(*)
FROM actors

UNION ALL

SELECT 'movie_actors', COUNT(*)
FROM movie_actors;