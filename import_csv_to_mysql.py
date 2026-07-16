"""
import_csv_to_sql.py
Imports CSV files from Dataset/ into the movie_analytics MySQL database.
Run this AFTER 01_create_database.sql and 02_create_tables.sql have been executed.
"""

import pandas as pd
import mysql.connector
from mysql.connector import Error
import os

# ------------------------------------------------------------------
# 1. Database connection settings
# ------------------------------------------------------------------
DB_CONFIG = {
    "host": "localhost",
    "user": "root",
    "password": "",   # no password
    "database": "movie_analytics"
}

DATASET_DIR = "Dataset"
BATCH_SIZE = 1000

# ------------------------------------------------------------------
# 2. Import order matters because of foreign keys.
#    Parents (movies, genres, actors) must load before children
#    (ratings, movie_genres, movie_actors).
# ------------------------------------------------------------------
IMPORT_ORDER = [
    ("movies.csv", "movies"),
    ("genres.csv", "genres"),
    ("actors.csv", "actors"),
    ("ratings.csv", "ratings"),
    ("movie_genres.csv", "movie_genres"),
    ("movie_actors.csv", "movie_actors"),
]


def get_connection():
    try:
        conn = mysql.connector.connect(**DB_CONFIG)
        if conn.is_connected():
            print(f"Connected to database '{DB_CONFIG['database']}'\n")
        return conn
    except Error as e:
        print(f"Connection failed: {e}")
        raise


def import_csv(conn, csv_path, table_name):
    if not os.path.exists(csv_path):
        print(f"✘ Skipped {table_name}: file not found at {csv_path}")
        return

    df = pd.read_csv(csv_path)
    df = df.where(pd.notnull(df), None)  # NaN -> NULL

    if df.empty:
        print(f"✘ Skipped {table_name}: CSV is empty")
        return

    columns = list(df.columns)
    col_list = ", ".join(f"`{c}`" for c in columns)
    placeholders = ", ".join(["%s"] * len(columns))
    insert_sql = f"INSERT INTO `{table_name}` ({col_list}) VALUES ({placeholders})"

    data = [tuple(row) for row in df.itertuples(index=False, name=None)]

    cursor = conn.cursor()
    total_rows = 0
    try:
        for i in range(0, len(data), BATCH_SIZE):
            batch = data[i:i + BATCH_SIZE]
            cursor.executemany(insert_sql, batch)
            total_rows += len(batch)
        conn.commit()
        print(f"✔ Imported {os.path.basename(csv_path)} ({total_rows:,} rows)")
    except Error as e:
        conn.rollback()
        print(f"✘ Error importing '{table_name}': {e}")
    finally:
        cursor.close()


def main():
    conn = get_connection()

    cursor = conn.cursor()
    cursor.execute("SET FOREIGN_KEY_CHECKS = 0;")
    cursor.close()

    for csv_file, table_name in IMPORT_ORDER:
        csv_path = os.path.join(DATASET_DIR, csv_file)
        import_csv(conn, csv_path, table_name)

    cursor = conn.cursor()
    cursor.execute("SET FOREIGN_KEY_CHECKS = 1;")
    cursor.close()

    conn.close()
    print("\nImport completed successfully.")


if __name__ == "__main__":
    main()