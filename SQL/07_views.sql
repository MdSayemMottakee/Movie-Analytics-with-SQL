-- ============================================================
-- Movie Analytics with SQL
-- File: 07_views.sql
--
-- Create reusable views for common analysis.
-- ============================================================


-- ============================================================
-- Remove existing views
-- ============================================================

DROP VIEW IF EXISTS movie_details;
DROP VIEW IF EXISTS movie_profit;
DROP VIEW IF EXISTS genre_ratings;
DROP VIEW IF EXISTS actor_movie_count;


-- ============================================================
-- 1. Movie Details
-- Combines movie information with ratings.
-- ============================================================

CREATE VIEW movie_details AS
SELECT
    m.movie_id,
    m.title,
    m.release_year,
    m.language,
    m.country,
    m.director,
    m.production_company,
    r.imdb_rating,
    r.metascore,
    r.vote_count
FROM movies m
JOIN ratings r
ON m.movie_id = r.movie_id;


-- ============================================================
-- 2. Movie Profit
-- Shows budget, revenue, and calculated profit.
-- ============================================================

CREATE VIEW movie_profit AS
SELECT
    movie_id,
    title,
    budget,
    revenue,
    (revenue - budget) AS profit
FROM movies;


-- ============================================================
-- 3. Genre Ratings
-- Average IMDb rating for each genre.
-- ============================================================

CREATE VIEW genre_ratings AS
SELECT
    g.genre_name,
    ROUND(AVG(r.imdb_rating),2) AS average_rating
FROM genres g
JOIN movie_genres mg
ON g.genre_id = mg.genre_id
JOIN ratings r
ON mg.movie_id = r.movie_id
GROUP BY g.genre_name;


-- ============================================================
-- 4. Actor Movie Count
-- Number of movies each actor has appeared in.
-- ============================================================

CREATE VIEW actor_movie_count AS
SELECT
    a.actor_id,
    a.actor_name,
    COUNT(ma.movie_id) AS total_movies
FROM actors a
JOIN movie_actors ma
ON a.actor_id = ma.actor_id
GROUP BY
    a.actor_id,
    a.actor_name;


-- ============================================================
-- Example Queries
-- ============================================================

SELECT *
FROM movie_details
LIMIT 10;

SELECT *
FROM movie_profit
ORDER BY profit DESC
LIMIT 10;

SELECT *
FROM genre_ratings
ORDER BY average_rating DESC;

SELECT *
FROM actor_movie_count
ORDER BY total_movies DESC
LIMIT 10;