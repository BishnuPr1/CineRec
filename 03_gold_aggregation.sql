-- Databricks notebook source
create schema if not exists cinerec.cinerec_gold;

-- COMMAND ----------

CREATE OR REPLACE TABLE cinerec.cinerec_gold.top_movies AS
select mov.movieId, mov.title, mov.genres, ROUND(avg(rat.rating),2) as avg_rating, count(rat.rating) as total_votes 
from cinerec.cinerec_silver.movies as mov
join cinerec.cinerec_silver.ratings as rat
on mov.movieId = rat.movieId
group by mov.movieId, mov.title, mov.genres
having total_votes > 50
order by avg_rating desc


-- COMMAND ----------

SELECT * FROM cinerec.cinerec_gold.top_movies LIMIT 10

-- COMMAND ----------

CREATE OR REPLACE TABLE cinerec.cinerec_gold.genre_popularity AS
select genre, ROUND(avg(rating),2) as avg_rating, count(rating) as total_votes 
from(
    select explode(split(mov.genres,'\\|')) as genre, rat.rating
from    cinerec.cinerec_silver.movies as mov
join cinerec.cinerec_silver.ratings as rat
on mov.movieId = rat.movieId
) 
group by genre
having total_votes > 50
order by total_votes desc

 

-- COMMAND ----------

select * from cinerec.cinerec_gold.genre_popularity limit 10

-- COMMAND ----------

CREATE OR REPLACE TABLE cinerec.cinerec_gold.user_preferences AS
select userid, genre, ROUND(avg(rating),2) as avg_rating, count(rating) as total_votes
from(
    select explode(split(mov.genres,'\\|')) as genre, rat.rating, rat.userID
from    cinerec.cinerec_silver.movies as mov
join cinerec.cinerec_silver.ratings as rat
on mov.movieId = rat.movieId
) 
group by genre, userID
having count(rating)>=3
order by total_votes desc


-- COMMAND ----------

select * from cinerec.cinerec_gold.user_preferences limit 10

-- COMMAND ----------

CREATE or REPLACE TABLE cinerec.cinerec_gold.recommendations AS    
select DISTINCT
up.userid,tm.movieId,tm.title,tm.avg_rating,tm.total_votes
from cinerec.cinerec_gold.user_preferences as up
join cinerec.cinerec_gold.top_movies as tm
on tm.genres like concat('%',up.genre,'%')
left join cinerec.cinerec_silver.ratings as seen
on up.userid = seen.userId and tm.movieId = seen.movieId
where seen.movieId is null
order by up.userid,tm.avg_rating desc

-- COMMAND ----------

SELECT * FROM cinerec.cinerec_gold.recommendations LIMIT 10