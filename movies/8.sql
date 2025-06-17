SELECT name
from people join stars ON people.id = stars.person_id
WHERE movie_id =
(SELECT id from movies WHERE title = "Toy Story");
