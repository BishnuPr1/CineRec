# 🎬 CineRec — Movie Recommendation Pipeline on Databricks
 
## Overview
An end-to-end data engineering project built on Databricks using the
Medallion Architecture (Bronze/Silver/Gold). The pipeline ingests raw
MovieLens data, transforms it through structured layers, and surfaces
insights and personalised movie recommendations via a SQL dashboard.
 
## Architecture
Raw CSV Files
↓
🥉 Bronze Layer  →  Raw ingestion (Delta Lake)
↓
🥈 Silver Layer  →  Cleaned & standardised tables
↓
🥇 Gold Layer    →  Aggregated, business-ready data
↓
📊 Dashboard     →  SQL Analytics & Recommendations

## Tech Stack
- **Platform:** Databricks (Learner Edition)
- **Language:** SQL (Spark SQL)
- **Storage:** Delta Lake
- **Dataset:** MovieLens Latest Small (100K ratings, 9K movies)
- **Dashboard:** Databricks AI/BI Dashboard
 
## Project Structure
notebooks/
├── 01_bronze_exploration.sql    # Raw data profiling
├── 02_silver_transformation.sql # Data cleaning & standardisation
└── 03_gold_aggregation.sql      # Aggregations & recommendations

## Data Pipeline
 
### 🥉 Bronze Layer
- Ingested raw MovieLens CSV files into Delta Lake tables
- Profiled data: 9,742 movies, 100,836 ratings, 3,683 tags
- Identified data quality issues for Silver transformation
 
### 🥈 Silver Layer
- Extracted release year from movie titles using REGEXP
- Converted Unix timestamps to readable dates
- Standardised tags to lowercase
- Removed movies with no genre data
 
### 🥇 Gold Layer
- **top_movies** — Highest rated movies with minimum 50 votes
- **genre_popularity** — Most popular genres by total ratings
- **user_preferences** — Per-user genre affinity scoring
- **recommendations** — Personalised movie recommendations per user
 
### 📊 Dashboard
- Top 10 Highest Rated Movies
- Genre Popularity Distribution
- Rating Distribution Analysis
- Most Recommended Unseen Movies
 
## Key SQL Concepts Used
- Window functions and aggregations
- REGEXP_EXTRACT and REGEXP_REPLACE for string parsing
- Subqueries and CTEs
- LEFT ANTI JOIN pattern for exclusion logic
- EXPLODE and SPLIT for array manipulation
 
## Dataset
MovieLens Latest Small dataset by GroupLens Research
👉 https://grouplens.org/datasets/movielens/latest/
