SELECT *
FROM most_popular_films
INTERSECT
SELECT *
FROM top_rated_films;

SELECT *
FROM most_popular_films
INTERSECT
SELECT *
FROM top_rated_films
ORDER BY release_year;
