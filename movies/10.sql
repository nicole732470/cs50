SELECT name
from people JOIN directors ON people.id = directors.person_id
WHERE movie_id in
(SELECT id
from movies JOIN ratings ON movies.id = ratings.movie_id
WHERE rating >= "9.0");
