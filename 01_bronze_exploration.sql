-- Databricks notebook source
-- Let's explore our raw movies table
SELECT * FROM cinerec.cinerec_bronze.movies
LIMIT 10;

-- COMMAND ----------

SELECT * FROM cinerec.cinerec_bronze.ratings
LIMIT 10;

-- COMMAND ----------

SELECT * FROM cinerec.cinerec_bronze.tags
LIMIT 10;

-- COMMAND ----------

SELECT 'movies' AS table_name, COUNT(*) AS row_count FROM cinerec.cinerec_bronze.movies
UNION ALL
SELECT 'ratings', COUNT(*) FROM cinerec.cinerec_bronze.ratings
UNION ALL
SELECT 'tags', COUNT(*) FROM cinerec.cinerec_bronze.tags;

-- COMMAND ----------

SELECT 
    COUNT(*) AS total_rows,
    COUNT(movieId) AS non_null_movieId,
    COUNT(title) AS non_null_title,
    COUNT(genres) AS non_null_genres
FROM cinerec.cinerec_bronze.movies;

-- COMMAND ----------

SELECT 
    rating,
    COUNT(*) AS count
FROM cinerec.cinerec_bronze.ratings
GROUP BY rating
ORDER BY rating;

-- COMMAND ----------

SELECT
    MIN(timestamp) AS earliest_rating,
    MAX(timestamp) AS latest_rating
FROM cinerec.cinerec_bronze.ratings;

-- COMMAND ----------

SELECT
    TIMESTAMP(MIN(timestamp)) AS earliest_rating,
    TIMESTAMP(MAX(timestamp)) AS latest_rating
FROM cinerec.cinerec_bronze.ratings;

-- COMMAND ----------

select * from cinerec.cinerec_bronze.tags
limit 10