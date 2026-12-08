-- Write your query here
SELECT
    a.name,
    p.title,
    e.location
FROM artists AS a
FULL OUTER JOIN paintings AS p
    ON a.artist_id = p.artist_id
FULL OUTER JOIN exhibitions AS e
    ON p.painting_id = e.painting_id;

