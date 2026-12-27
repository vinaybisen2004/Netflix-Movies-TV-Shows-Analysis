CREATE DATABASE netflix_db;
USE netflix_db;



USE netflix_db;

SELECT COUNT(*) 
FROM netflix_cleaned;


USE netflix_db;

-- 1. Count total Movies and TV Shows
SELECT type, COUNT(*) AS total
FROM netflix_cleaned
GROUP BY type;


-- 2. Find content by country
SELECT country, COUNT(*) AS total_content
FROM netflix_cleaned
WHERE country IS NOT NULL
GROUP BY country
ORDER BY total_content DESC;


-- 3. Find yearly content releases
SELECT release_year, COUNT(*) AS total_content
FROM netflix_cleaned
GROUP BY release_year
ORDER BY release_year;


-- 4. Find the most common genres
SELECT listed_in, COUNT(*) AS total
FROM netflix_cleaned
GROUP BY listed_in
ORDER BY total DESC
LIMIT 10;


-- 5. Count ratings by category
SELECT rating, COUNT(*) AS total
FROM netflix_cleaned
GROUP BY rating
ORDER BY total DESC;


-- 6. Find the longest movies
SELECT title, duration_min
FROM netflix_cleaned
WHERE type = 'Movie'
ORDER BY duration_min DESC
LIMIT 10;


-- 7. Count content by director
SELECT director, COUNT(*) AS total_content
FROM netflix_cleaned
WHERE director IS NOT NULL
GROUP BY director
ORDER BY total_content DESC
LIMIT 10;


-- 8. Rank countries by content production
SELECT country, COUNT(*) AS total_content,
       RANK() OVER (ORDER BY COUNT(*) DESC) AS country_rank
FROM netflix_cleaned
WHERE country IS NOT NULL
GROUP BY country;


-- 9. Find the oldest content
SELECT title, type, release_year
FROM netflix_cleaned
WHERE release_year = (
    SELECT MIN(release_year)
    FROM netflix_cleaned
);


-- 10. Calculate average movie duration
SELECT AVG(duration_min) AS average_duration
FROM netflix_cleaned
WHERE type = 'Movie';




