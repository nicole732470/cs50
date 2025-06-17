SELECT name from people
JOIN stars ON people.id = stars.person_id
WHERE movie_id in
(SELECT movie_id from stars
WHERE person_id =
(SELECT id from people
WHERE name = "Kevin Bacon" AND birth = "1958"))
AND people.name != "Kevin Bacon";

