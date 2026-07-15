-- ============================================================
-- Movie Analytics with SQL
-- File: 04_data_validation.sql
--
-- This script checks the quality of the imported data before
-- starting the analysis. No data is modified.
-- ============================================================


-- ============================================================
-- 1. Check total rows in each table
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


-- ============================================================
-- 2. Check for NULL values
-- ============================================================

SELECT *
FROM movies
WHERE movie_id IS NULL
   OR title IS NULL;

SELECT *
FROM ratings
WHERE rating_id IS NULL
   OR movie_id IS NULL;

SELECT *
FROM genres
WHERE genre_id IS NULL
   OR genre_name IS NULL;

SELECT *
FROM actors
WHERE actor_id IS NULL
   OR actor_name IS NULL;


-- ============================================================
-- 3. Check for duplicate movies
-- ============================================================

SELECT
    title,
    release_year,
    director,
    COUNT(*) AS duplicate_count
FROM movies
GROUP BY title, release_year, director
HAVING COUNT(*) > 1;


-- ============================================================
-- 4. Check duplicate ratings
-- ============================================================

SELECT
    movie_id,
    COUNT(*) AS duplicate_count
FROM ratings
GROUP BY movie_id
HAVING COUNT(*) > 1;


-- ============================================================
-- 5. Check duplicate genres
-- ============================================================

SELECT
    genre_name,
    COUNT(*) AS duplicate_count
FROM genres
GROUP BY genre_name
HAVING COUNT(*) > 1;


-- ============================================================
-- 6. Check duplicate actors
-- ============================================================

SELECT
    actor_name,
    birth_year,
    COUNT(*) AS duplicate_count
FROM actors
GROUP BY actor_name, birth_year
HAVING COUNT(*) > 1;


-- ============================================================
-- 7. Validate movie runtime
-- ============================================================

SELECT *
FROM movies
WHERE runtime_minutes <= 0;


-- ============================================================
-- 8. Validate budget and revenue
-- ============================================================

SELECT *
FROM movies
WHERE budget < 0
   OR revenue < 0;


-- ============================================================
-- 9. Validate release year
-- ============================================================

SELECT *
FROM movies
WHERE release_year < 1888
   OR release_year > YEAR(CURDATE()) + 1;


-- ============================================================
-- 10. Validate IMDb rating
-- ============================================================

SELECT *
FROM ratings
WHERE imdb_rating < 0
   OR imdb_rating > 10;


-- ============================================================
-- 11. Validate Metascore
-- ============================================================

SELECT *
FROM ratings
WHERE metascore < 0
   OR metascore > 100;


-- ============================================================
-- 12. Validate vote count
-- ============================================================

SELECT *
FROM ratings
WHERE vote_count < 0;


-- ============================================================
-- 13. Validate actor birth year
-- ============================================================

SELECT *
FROM actors
WHERE birth_year < 1850
   OR birth_year > YEAR(CURDATE());


-- ============================================================
-- 14. Check orphan ratings
-- ============================================================

SELECT r.*
FROM ratings r
LEFT JOIN movies m
ON r.movie_id = m.movie_id
WHERE m.movie_id IS NULL;


-- ============================================================
-- 15. Check orphan movie genres
-- ============================================================

SELECT mg.*
FROM movie_genres mg
LEFT JOIN movies m
ON mg.movie_id = m.movie_id
LEFT JOIN genres g
ON mg.genre_id = g.genre_id
WHERE m.movie_id IS NULL
   OR g.genre_id IS NULL;


-- ============================================================
-- 16. Check orphan movie actors
-- ============================================================

SELECT ma.*
FROM movie_actors ma
LEFT JOIN movies m
ON ma.movie_id = m.movie_id
LEFT JOIN actors a
ON ma.actor_id = a.actor_id
WHERE m.movie_id IS NULL
   OR a.actor_id IS NULL;


-- ============================================================
-- 17. Movies without ratings
-- ============================================================

SELECT
    m.movie_id,
    m.title
FROM movies m
LEFT JOIN ratings r
ON m.movie_id = r.movie_id
WHERE r.movie_id IS NULL;


-- ============================================================
-- 18. Movies without genres
-- ============================================================

SELECT
    m.movie_id,
    m.title
FROM movies m
LEFT JOIN movie_genres mg
ON m.movie_id = mg.movie_id
WHERE mg.movie_id IS NULL;


-- ============================================================
-- 19. Movies without actors
-- ============================================================

SELECT
    m.movie_id,
    m.title
FROM movies m
LEFT JOIN movie_actors ma
ON m.movie_id = ma.movie_id
WHERE ma.movie_id IS NULL;


-- ============================================================
-- 20. Check empty text values
-- ============================================================

SELECT *
FROM movies
WHERE TRIM(title) = ''
   OR TRIM(language) = ''
   OR TRIM(country) = ''
   OR TRIM(director) = ''
   OR TRIM(production_company) = '';

SELECT *
FROM actors
WHERE TRIM(actor_name) = ''
   OR TRIM(gender) = ''
   OR TRIM(nationality) = '';

SELECT *
FROM genres
WHERE TRIM(genre_name) = '';