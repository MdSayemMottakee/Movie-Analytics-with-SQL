-- ============================================================
-- Movie Analytics with SQL
-- File: 04_exploration.sql
--
-- Basic exploration of the dataset to understand its structure
-- before performing deeper analysis.
-- ============================================================


-- ============================================================
-- 1. Preview the movies table
-- ============================================================

SELECT *
FROM movies
LIMIT 10;


-- ============================================================
-- 2. Preview the ratings table
-- ============================================================

SELECT *
FROM ratings
LIMIT 10;


-- ============================================================
-- 3. Preview the actors table
-- ============================================================

SELECT *
FROM actors
LIMIT 10;


-- ============================================================
-- 4. Count records in each table
-- ============================================================

SELECT COUNT(*) AS total_movies
FROM movies;

SELECT COUNT(*) AS total_ratings
FROM ratings;

SELECT COUNT(*) AS total_actors
FROM actors;

SELECT COUNT(*) AS total_genres
FROM genres;


-- ============================================================
-- 5. Number of distinct languages
-- ============================================================

SELECT COUNT(DISTINCT language) AS total_languages
FROM movies;


-- ============================================================
-- 6. Number of distinct countries
-- ============================================================

SELECT COUNT(DISTINCT country) AS total_countries
FROM movies;


-- ============================================================
-- 7. Number of distinct directors
-- ============================================================

SELECT COUNT(DISTINCT director) AS total_directors
FROM movies;


-- ============================================================
-- 8. Release year range
-- ============================================================

SELECT
    MIN(release_year) AS first_movie,
    MAX(release_year) AS latest_movie
FROM movies;


-- ============================================================
-- 9. Runtime statistics
-- ============================================================

SELECT
    MIN(runtime_minutes) AS shortest_movie,
    MAX(runtime_minutes) AS longest_movie,
    ROUND(AVG(runtime_minutes),2) AS average_runtime
FROM movies;


-- ============================================================
-- 10. Budget statistics
-- ============================================================

SELECT
    MIN(budget) AS minimum_budget,
    MAX(budget) AS maximum_budget,
    ROUND(AVG(budget),2) AS average_budget
FROM movies;


-- ============================================================
-- 11. Revenue statistics
-- ============================================================

SELECT
    MIN(revenue) AS minimum_revenue,
    MAX(revenue) AS maximum_revenue,
    ROUND(AVG(revenue),2) AS average_revenue
FROM movies;


-- ============================================================
-- 12. IMDb rating statistics
-- ============================================================

SELECT
    MIN(imdb_rating) AS lowest_rating,
    MAX(imdb_rating) AS highest_rating,
    ROUND(AVG(imdb_rating),2) AS average_rating
FROM ratings;


-- ============================================================
-- 13. Movies released each year
-- ============================================================

SELECT
    release_year,
    COUNT(*) AS total_movies
FROM movies
GROUP BY release_year
ORDER BY release_year;


-- ============================================================
-- 14. Top 10 languages by movie count
-- ============================================================

SELECT
    language,
    COUNT(*) AS total_movies
FROM movies
GROUP BY language
ORDER BY total_movies DESC
LIMIT 10;


-- ============================================================
-- 15. Top 10 countries by movie count
-- ============================================================

SELECT
    country,
    COUNT(*) AS total_movies
FROM movies
GROUP BY country
ORDER BY total_movies DESC
LIMIT 10;


-- ============================================================
-- 16. Top 10 directors by number of movies
-- ============================================================

SELECT
    director,
    COUNT(*) AS total_movies
FROM movies
GROUP BY director
ORDER BY total_movies DESC
LIMIT 10;


-- ============================================================
-- 17. Most common genres
-- ============================================================

SELECT
    g.genre_name,
    COUNT(*) AS total_movies
FROM movie_genres mg
JOIN genres g
ON mg.genre_id = g.genre_id
GROUP BY g.genre_name
ORDER BY total_movies DESC;


-- ============================================================
-- 18. Gender distribution of actors
-- ============================================================

SELECT
    gender,
    COUNT(*) AS total_actors
FROM actors
GROUP BY gender
ORDER BY total_actors DESC;


-- ============================================================
-- 19. Top 10 actor nationalities
-- ============================================================

SELECT
    nationality,
    COUNT(*) AS total_actors
FROM actors
GROUP BY nationality
ORDER BY total_actors DESC
LIMIT 10;


-- ============================================================
-- 20. Highest rated movies
-- ============================================================

SELECT
    m.title,
    r.imdb_rating,
    r.vote_count
FROM movies m
JOIN ratings r
ON m.movie_id = r.movie_id
ORDER BY r.imdb_rating DESC, r.vote_count DESC
LIMIT 10;