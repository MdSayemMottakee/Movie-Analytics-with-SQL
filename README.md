# Movie Analytics with SQL

A SQL portfolio project that covers the full workflow of working with a relational database — from schema design and data import to validation, exploration, business analysis, and views.

Built with **MariaDB / MySQL** and **Python (Pandas)** for data import.

---

## Overview

The database holds a movie dataset with six related tables:

| Table | Rows |
|---|---|
| movies | 10,000 |
| ratings | 10,000 |
| genres | 20 |
| movie_genres | 25,000 |
| actors | 8,000 |
| movie_actors | 60,000 |

---

## Technologies

- SQL (MariaDB / MySQL)
- Python 3
- Pandas
- mysql-connector-python
- DBeaver

---

## Project Structure

```
Movie-Analytics-with-SQL/
│
├── Dataset/
│   ├── movies.csv
│   ├── ratings.csv
│   ├── genres.csv
│   ├── movie_genres.csv
│   ├── actors.csv
│   └── movie_actors.csv
│
├── SQL/
│   ├── 01_create_database.sql
│   ├── 02_create_tables.sql
│   ├── 03_data_validation.sql
│   ├── 04_exploration.sql
│   ├── 05_analysis.sql
│   └── 06_views.sql
│
├── images/
├── import_csv_to_mysql.py
├── requirements.txt
└── README.md
```

---

## Database Schema

Six tables connected through primary and foreign keys.

![Database diagram showing all six tables and their relationships](images/Diagram.png)

### Table Details

**movies** — Core table. Stores title, release year, runtime, budget, revenue, language, country, director, and production company.

**ratings** — One rating per movie. Stores IMDb rating, Metascore, and vote count. Links to `movies` via `movie_id`.

**genres** — A lookup table of 20 genres.

**movie_genres** — Junction table that maps movies to genres (many-to-many).

**actors** — Stores actor name, gender, birth year, and nationality.

**movie_actors** — Junction table that maps movies to actors (many-to-many). Includes the character's role name.

### Relationships

- One movie has one rating entry.
- One movie can belong to multiple genres.
- One genre can be shared across multiple movies.
- One movie can have multiple actors.
- One actor can appear in multiple movies.

---

## How to Run

### 1. Clone the repository

```bash
git clone https://github.com/MdSayemMottakee/Movie-Analytics-with-SQL.git
```

### 2. Create the database

Run `SQL/01_create_database.sql` in your SQL client or terminal. This creates the `movie_analytics` database.

### 3. Create the tables

Run `SQL/02_create_tables.sql`. This creates all six tables with their constraints and indexes.

### 4. Install Python dependencies

```bash
pip install -r requirements.txt
```

### 5. Import the dataset

```bash
python import_csv_to_mysql.py
```

The script reads each CSV file from the `Dataset/` folder and loads it into the corresponding table. Tables are loaded in the correct order to satisfy foreign key constraints (parent tables first).

> By default, the script connects to `localhost` with the `root` user and no password. Update the `DB_CONFIG` dictionary in `import_csv_to_mysql.py` if your setup is different.

### 6. Run the SQL scripts

Execute the remaining scripts in order:

```
SQL/03_data_validation.sql
SQL/04_exploration.sql
SQL/05_analysis.sql
SQL/06_views.sql
```

---

## What Each Script Does

### 01_create_database.sql
Creates the `movie_analytics` database and selects it as the active database.

### 02_create_tables.sql
Creates all six tables with:
- Primary keys on every table
- Foreign key constraints with `ON DELETE CASCADE`
- CHECK constraints on numeric fields (rating range, positive runtime, non-negative budget)
- Indexes on frequently queried columns (`movie_id`, `genre_id`, `actor_id`, `release_year`, `director`)

### 03_data_validation.sql
Runs 20 checks on the imported data before any analysis begins. No data is modified. Checks include:

- Row counts across all tables
- NULL values in required columns
- Duplicate movies, ratings, genres, and actors
- Out-of-range values (runtime, budget, revenue, IMDb rating, Metascore, birth year)
- Orphan records in junction and child tables
- Movies missing ratings, genres, or actors
- Empty strings in text fields

### 04_exploration.sql
Explores the dataset structure with basic queries:

- Preview each table
- Count records
- Runtime, budget, and revenue statistics
- Release year range
- Language and country distribution
- Director counts
- Genre distribution
- Actor gender distribution and nationalities
- Top-rated movies

### 05_analysis.sql
Business-focused queries using joins, aggregations, CTEs, window functions, and subqueries:

- Top 10 highest-rated movies
- Top 10 highest-grossing movies
- Most profitable movies (revenue minus budget)
- Average IMDb rating by genre
- Movie count by country and language
- Directors with the most movies
- Highest-rated movie in each release year (using `RANK()` with `PARTITION BY`)
- Revenue rank across all movies (using `RANK()`)
- Top 3 movies by revenue within each country (using `ROW_NUMBER()`)
- Movie performance category (Blockbuster / Hit / Average / Low Performer using `CASE`)
- Top production companies by total revenue
- Most active actors
- Average runtime by genre
- Movies with above-average IMDb rating (using a subquery)

### 06_views.sql
Creates four reusable views:

| View | Description |
|---|---|
| `movie_details` | Joins `movies` and `ratings` into one flat view |
| `movie_profit` | Shows budget, revenue, and calculated profit for each movie |
| `genre_ratings` | Average IMDb rating per genre |
| `actor_movie_count` | Number of movies each actor has appeared in |

---

## Screenshots

### Table Data

![Actors table data in DBeaver showing actor records with name, gender, birth year, and nationality](images/table.png)

---

### Preview — Top 10 Movies Table

![Preview of the top 10 rows from the movies table showing movie details including title, year, runtime, budget, revenue, language, country, director, and production company](images/Preview%20the%20top%2010%20movies%20table.png)

---

### Highest Rated Movies

Top 10 movies ordered by IMDb rating and vote count.

![Query result showing the top 10 highest-rated movies with their IMDb rating and vote count](images/Highest%20rated%20movies.png)

---

### Most Common Genres

All 20 genres ranked by the number of movies they appear in.

![Query result showing genre names and their movie counts, with Mystery at the top with 1,303 movies](images/Most%20common%20genres.png)

---

### Most Profitable Movies

Top 10 movies by profit (revenue minus budget).

![Query result showing the most profitable movies with budget, revenue, and profit columns](images/Most%20profitable%20movies.png)

---

### Top 10 Actor Nationalities

Actor count grouped by nationality.

![Query result showing the top 10 nationalities of actors in the dataset, led by Spanish with 614 actors](images/Top%2010%20actor%20nationalities.png)

---

## SQL Concepts Demonstrated

- `SELECT`, `WHERE`, `ORDER BY`, `GROUP BY`, `HAVING`
- `INNER JOIN`, `LEFT JOIN`
- Aggregate functions (`COUNT`, `SUM`, `AVG`, `MIN`, `MAX`)
- `CASE` expressions
- Common Table Expressions (CTEs)
- Window functions (`RANK`, `ROW_NUMBER`, `PARTITION BY`)
- Subqueries
- Views

---

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.
