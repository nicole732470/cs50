SELECT title from movies
JOIN ratings ON movies.id = ratings.movie_id
WHERE id in
(SELECT movie_id from stars
WHERE person_id =
(SELECT id from people WHERE name = "Chadwick Boseman"))
ORDER BY rating DESC
LIMIT 5;
