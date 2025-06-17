SELECT title from movies
WHERE
id in
(SELECT movie_id from stars
WHERE person_id in
(SELECT id from people WHERE name = "Bradley Cooper"))

AND id in
(SELECT movie_id from stars
WHERE person_id in
(SELECT id from people WHERE name = "Jennifer Lawrence"));
