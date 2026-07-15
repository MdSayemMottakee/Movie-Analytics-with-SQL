-- ============================================================
-- Movie Analytics with SQL
-- File: 02_create_tables.sql
--
-- This script creates all tables, relationships, and indexes
-- used in the project. Existing tables are removed first so
-- the database can be rebuilt from scratch during development.
-- ============================================================


-- Remove existing tables
DROP TABLE IF EXISTS movie_actors;
DROP TABLE IF EXISTS movie_genres;
DROP TABLE IF EXISTS ratings;
DROP TABLE IF EXISTS actors;
DROP TABLE IF EXISTS genres;
DROP TABLE IF EXISTS movies;


-- ============================================================
-- Movies
-- ============================================================

CREATE TABLE movies (
    movie_id            INT PRIMARY KEY,
    title               VARCHAR(255) NOT NULL,
    release_year        YEAR,
    runtime_minutes     INT CHECK (runtime_minutes > 0),
    budget              BIGINT CHECK (budget >= 0),
    revenue             BIGINT CHECK (revenue >= 0),
    language            VARCHAR(50),
    country             VARCHAR(100),
    director            VARCHAR(150),
    production_company  VARCHAR(150)
);


-- ============================================================
-- Ratings
-- ============================================================

CREATE TABLE ratings (
    rating_id      INT PRIMARY KEY,
    movie_id       INT NOT NULL,
    imdb_rating    DECIMAL(3,1) CHECK (imdb_rating BETWEEN 0 AND 10),
    metascore      INT CHECK (metascore BETWEEN 0 AND 100),
    vote_count     INT CHECK (vote_count >= 0),

    CONSTRAINT fk_ratings_movie
        FOREIGN KEY (movie_id)
        REFERENCES movies(movie_id)
        ON DELETE CASCADE
);


-- ============================================================
-- Genres
-- ============================================================

CREATE TABLE genres (
    genre_id      INT PRIMARY KEY,
    genre_name    VARCHAR(50) NOT NULL UNIQUE
);


-- ============================================================
-- Movie - Genre (Many-to-Many)
-- ============================================================

CREATE TABLE movie_genres (
    movie_id    INT NOT NULL,
    genre_id    INT NOT NULL,

    PRIMARY KEY (movie_id, genre_id),

    CONSTRAINT fk_moviegenres_movie
        FOREIGN KEY (movie_id)
        REFERENCES movies(movie_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_moviegenres_genre
        FOREIGN KEY (genre_id)
        REFERENCES genres(genre_id)
        ON DELETE CASCADE
);


-- ============================================================
-- Actors
-- ============================================================

CREATE TABLE actors (
    actor_id       INT PRIMARY KEY,
    actor_name     VARCHAR(150) NOT NULL,
    gender         VARCHAR(20),
    birth_year     YEAR,
    nationality    VARCHAR(100)
);


-- ============================================================
-- Movie - Actor (Many-to-Many)
-- ============================================================

CREATE TABLE movie_actors (
    movie_id      INT NOT NULL,
    actor_id      INT NOT NULL,
    role_name     VARCHAR(150),

    PRIMARY KEY (movie_id, actor_id),

    CONSTRAINT fk_movieactors_movie
        FOREIGN KEY (movie_id)
        REFERENCES movies(movie_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_movieactors_actor
        FOREIGN KEY (actor_id)
        REFERENCES actors(actor_id)
        ON DELETE CASCADE
);


-- ============================================================
-- Indexes
-- ============================================================

CREATE INDEX idx_ratings_movie_id
ON ratings(movie_id);

CREATE INDEX idx_moviegenres_genre_id
ON movie_genres(genre_id);

CREATE INDEX idx_movieactors_actor_id
ON movie_actors(actor_id);

CREATE INDEX idx_movies_release_year
ON movies(release_year);

CREATE INDEX idx_movies_director
ON movies(director);