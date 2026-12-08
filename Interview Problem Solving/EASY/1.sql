SELECT city AS city_name
FROM city_a
INTERSECT
SELECT city AS city_name
FROM city_b
ORDER BY city_name ASC;

