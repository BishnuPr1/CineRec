-- Databricks notebook source
CREATE SCHEMA IF NOT EXISTS cinerec.cinerec_silver;

-- COMMAND ----------

-- DBTITLE 1,Create movies silver table
CREATE OR REPLACE TABLE cinerec.cinerec_silver.movies AS
SELECT 
    movieId, 
    TRIM(REGEXP_REPLACE(title, '\\(\\d{4}\\)', '')) AS title, 
    TRY_CAST(REGEXP_EXTRACT(title, '\\((\\d{4})\\)', 1) AS INT) AS release_year, 
    genres 
FROM cinerec.cinerec_bronze.movies
WHERE genres != '(no genres listed)'

-- COMMAND ----------

SELECT * FROM cinerec.cinerec_silver.movies LIMIT 10;

-- COMMAND ----------

CREATE OR REPLACE TABLE cinerec.cinerec_silver.ratings AS
SELECT userId, movieId, rating, TIMESTAMP(timestamp) as rated_at
FROM cinerec.cinerec_bronze.ratings

-- COMMAND ----------

select * from cinerec.cinerec_silver.ratings limit 10

-- COMMAND ----------

CREATE OR REPLACE TABLE cinerec.cinerec_silver.tags AS
SELECT userId, movieId, LOWER(tag) AS tag, TIMESTAMP(timestamp) as tagged_at
FROM cinerec.cinerec_bronze.tags

-- COMMAND ----------

select * from cinerec.cinerec_silver.tags limit 10