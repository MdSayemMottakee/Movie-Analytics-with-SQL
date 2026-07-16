-- ============================================================
-- Movie Analytics with SQL
-- File: 05_analysis.sql
--
-- Business-oriented analysis using SQL.
-- ============================================================


-- ============================================================
-- 1. Top 10 highest-rated movies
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


-- ============================================================
-- 2. Top 10 highest-grossing movies
-- ============================================================

SELECT
    title,
    revenue
FROM movies
ORDER BY revenue DESC
LIMIT 10;


-- ============================================================
-- 3. Most profitable movies
-- ============================================================

SELECT
    title,
    budget,
    revenue,
    (revenue - budget) AS profit
FROM movies
ORDER BY profit DESC
LIMIT 10;


-- ============================================================
-- 4. Average IMDb rating by genre
-- ============================================================

SELECT
    g.genre_name,
    ROUND(AVG(r.imdb_rating),2) AS average_rating
FROM genres g
JOIN movie_genres mg
ON g.genre_id = mg.genre_id
JOIN ratings r
ON mg.movie_id = r.movie_id
GROUP BY g.genre_name
ORDER BY average_rating DESC;


-- ============================================================
-- 5. Number of movies by country
-- ============================================================

SELECT
    country,
    COUNT(*) AS total_movies
FROM movies
GROUP BY country
ORDER BY total_movies DESC;


-- ============================================================
-- 6. Number of movies by language
-- ============================================================

SELECT
    language,
    COUNT(*) AS total_movies
FROM movies
GROUP BY language
ORDER BY total_movies DESC;


-- ============================================================
-- 7. Directors with the most movies
-- ============================================================

SELECT
    director,
    COUNT(*) AS total_movies
FROM movies
GROUP BY director
ORDER BY total_movies DESC
LIMIT 10;


-- ============================================================
-- 8. Highest-rated movie in each release year
-- ============================================================

WITH ranked_movies AS
(
    SELECT
        m.release_year,
        m.title,
        r.imdb_rating,
        RANK() OVER
        (
            PARTITION BY m.release_year
            ORDER BY r.imdb_rating DESC
        ) AS movie_rank
    FROM movies m
    JOIN ratings r
    ON m.movie_id = r.movie_id
)

SELECT
    release_year,
    title,
    imdb_rating
FROM ranked_movies
WHERE movie_rank = 1
ORDER BY release_year;


-- ============================================================
-- 9. Rank movies by revenue
-- ============================================================

SELECT
    title,
    revenue,
    RANK() OVER (ORDER BY revenue DESC) AS revenue_rank
FROM movies;


-- ============================================================
-- 10. Top 3 movies by revenue in each country
-- ============================================================

WITH country_rank AS
(
    SELECT
        country,
        title,
        revenue,
        ROW_NUMBER() OVER
        (
            PARTITION BY country
            ORDER BY revenue DESC
        ) AS row_num
    FROM movies
)

SELECT
    country,
    title,
    revenue
FROM country_rank
WHERE row_num <= 3
ORDER BY country, revenue DESC;


-- ============================================================
-- 11. Movie performance category
-- ============================================================

SELECT
    title,
    revenue,
    CASE
        WHEN revenue >= 700000000 THEN 'Blockbuster'
        WHEN revenue >= 300000000 THEN 'Hit'
        WHEN revenue >= 100000000 THEN 'Average'
        ELSE 'Low Performer'
    END AS performance
FROM movies;


-- ============================================================
-- 12. Production companies with highest total revenue
-- ============================================================

SELECT
    production_company,
    SUM(revenue) AS total_revenue
FROM movies
GROUP BY production_company
ORDER BY total_revenue DESC
LIMIT 10;


-- ============================================================
-- 13. Most active actors
-- ============================================================

SELECT
    a.actor_name,
    COUNT(ma.movie_id) AS total_movies
FROM actors a
JOIN movie_actors ma
ON a.actor_id = ma.actor_id
GROUP BY a.actor_name
ORDER BY total_movies DESC
LIMIT 10;


-- ============================================================
-- 14. Average movie runtime by genre
-- ============================================================

SELECT
    g.genre_name,
    ROUND(AVG(m.runtime_minutes),2) AS average_runtime
FROM genres g
JOIN movie_genres mg
ON g.genre_id = mg.genre_id
JOIN movies m
ON mg.movie_id = m.movie_id
GROUP BY g.genre_name
ORDER BY average_runtime DESC;


-- ============================================================
-- 15. Movies with above-average IMDb rating
-- ============================================================

SELECT
    m.title,
    r.imdb_rating
FROM movies m
JOIN ratings r
ON m.movie_id = r.movie_id
WHERE r.imdb_rating >
(
    SELECT AVG(imdb_rating)
    FROM ratings
)
ORDER BY r.imdb_rating DESC;