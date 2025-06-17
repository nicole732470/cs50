SELECT DISTINCT name
from people JOIN stars ON people.id = stars.person_id
WHERE movie_id in
(SELECT id from movies WHERE year = "2004")
ORDER BY birth ASC;
