SELECT *
FROM top_rated_films
EXCEPT
SELECT *
FROM most_popular_films
ORDER BY release_year DESC;