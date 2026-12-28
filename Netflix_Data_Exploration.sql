Netflix Data Exploration Using SQL

SQL Queries

1. View all records
SELECT *
FROM netflix_titles
LIMIT 10;

2. Count total titles
SELECT COUNT(*) AS total_titles
FROM netflix_titles;

3. Movies or TV Shows?
SELECT type, COUNT(*) AS total_content
FROM netflix_titles
GROUP BY type;

4. Display only movies 
SELECT *
FROM netflix_titles
WHERE type = 'Movie'
LIMIT 20;

5. Different content ratings 
SELECT DISTINCT rating
FROM netflix_titles
ORDER BY rating;
*  Netflix offers different content ratings for children, teenagers and adults. The dataset also contains a few unexpected duration values in the rating column, indicating possible data-quality issues.

6. Display only TV Shows 
SELECT *
FROM netflix_titles
WHERE type = 'TV Show'
LIMIT 20;

7. Movies were released after 2020?
SELECT *
FROM netflix_titles
WHERE type = 'Movie'
AND release_year > 2020
LIMIT 20;

8. Most Common Content Ratings
SELECT rating, COUNT(*) AS total_titles
FROM netflix_titles
GROUP BY rating
ORDER BY total_titles DESC;

9. Countries With the Most Netflix Content
SELECT country, COUNT(*) AS total_titles
FROM netflix_titles
WHERE country IS NOT NULL
GROUP BY country
ORDER BY total_titles DESC
LIMIT 10;
*Counts country entries, not exact individual-country production totals, because some cells contain multiple countries.

10.  Most Recently Added Content
SELECT title, type, date_added
FROM netflix_titles
WHERE date_added IS NOT NULL
ORDER BY date_added DESC
LIMIT 10;

11. Top 10 Indian Movies
SELECT title, release_year, rating, duration
FROM netflix_titles
WHERE country LIKE '%India%'
AND type = 'Movie'
ORDER BY release_year DESC
LIMIT 10;

12. Top 10 Indian TV Shows
SELECT title, release_year, rating, duration
FROM netflix_titles
WHERE country LIKE '%India%'
AND type = 'TV Show'
ORDER BY release_year DESC
LIMIT 10;
