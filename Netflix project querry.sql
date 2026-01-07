CREATE DATABASE netflix_project; 
USE netflix_project; 


describe netflix; 

SELECT * FROM netflix; 

SELECT 
    title,
    date_added
FROM netflix
LIMIT 10;

SELECT 
	type, 
    count(*) as total_Movie_and_TVShow
FROM netflix
GROUP BY type; 


ALTER TABLE netflix
ADD COLUMN date_added_new DATE;

SET SQL_SAFE_UPDATES = 0;

UPDATE netflix
SET date_added_new = STR_TO_DATE(date_added, '%M %d, %Y')
WHERE date_added IS NOT NULL;

SET SQL_SAFE_UPDATES = 1;

-- 1. Count the number of Movies vs TV Shows
SELECT 
	type, 
    count(*) AS total_Movies_And_TV_Shows
FROM netflix 
GROUP BY type;


-- 2. Find the most common rating for movies and TV shows
SELECT 
	type, 
    rating
FROM (
	SELECT type,rating, 
    RANK() OVER (partition by type order by count(*) DESC) AS rnk
FROM netflix
GROUP BY 
	type, 
    rating
)t 
WHERE rnk = 1; 

-- 3. List all movies released in a specific year (e.g., 2020)
SELECT 
	title,
    release_year
FROM netflix
WHERE type = 'Movie' AND release_year = 2020; 

-- 4. Find the top 5 countries with the most content on Netflix


-- 5. Identify the longest movie
SELECT 
    title, 
    duration
FROM netflix
WHERE type = 'Movie'
ORDER BY CAST(SUBSTRING_INDEX(duration, ' ', 1) AS UNSIGNED) DESC
LIMIT 1;

-- 6. Find content added in the last 5 years
SELECT 
	title , 
    date_added_new
FROM netflix
WHERE date_added_new >= curdate() - INTERVAL 5 year; 

-- 7. Find all the movies/TV shows by director 'Rajiv Chilaka'!
SELECT * 
FROM netflix
WHERE director LIKE '%Rajiv%';

-- 8. List all TV shows with more than 5 seasons
SELECT 
	title, 
    duration 
FROM netflix
WHERE type = 'TV Show' 
AND CAST(SUBSTRING_INDEX(duration, '',1) AS unsigned)>5; 

-- 9. Count the number of content items in each genre
SELECT 
	listed_in AS genre, 
    count(*) as total
FROM netflix
GROUP BY listed_in;

/* 10.Find each year and the average numbers of content release in
India on netflix.
return top 5 year with highest avg content release! */

SELECT 
	release_year, 
    COUNT(*) AS total_count
FROM netflix
WHERE country LIKE	 '%India%'
GROUP BY release_year
order by total_count DESC
LIMIT 5; 


-- 11. List all movies that are documentaries
SELECT 
	title, 
    listed_in 
FROM netflix 
WHERE type = 'Movie' 
AND listed_in LIKE '%Documentaries%';

-- 12. Find all content without a director
SELECT 
	title, 
    type, 
    director
FROM netflix
WHERE director IS NULL OR director = ''; 


-- 13. Find how many movies actor 'Salman Khan' appeared in last 10 years!
SELECT 
    COUNT(*) AS total_movies
FROM netflix
WHERE type = 'Movie'
  AND cast LIKE '%Salman Khan%'
  AND release_year >= YEAR(CURDATE()) - 10;
  
/* 14. Find the top 10 actors who have appeared in the highest
number of movies produced in India. */

SELECT 
    `cast`, 
    COUNT(*) AS total_movies
FROM netflix
WHERE country LIKE '%India%'
  AND `cast` IS NOT NULL
  AND `cast` <> ''
GROUP BY `cast`
ORDER BY total_movies DESC
LIMIT 10;

/* 15. Categorize the content based on the presence of the keywords
'kill' and 'violence' in the description field. Label content containing
these keywords as 'Bad' and all other content as 'Good'. Count how
many items fall into each category. */ 

SELECT 
	title, 
    description, 
CASE 
	WHEN description LIKE '%kill%' 
		OR description LIKE '%violence%'
	THEN 'Bad' 
    ELSE 'Good' 
  END AS category 
FROM netflix; 














