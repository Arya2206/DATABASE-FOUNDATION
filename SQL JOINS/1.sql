SELECT
    b.title,
    COALESCE(a.author_name, '') AS author_name
FROM books AS b
LEFT JOIN authors AS a
    ON b.author_id = a.author_id;


