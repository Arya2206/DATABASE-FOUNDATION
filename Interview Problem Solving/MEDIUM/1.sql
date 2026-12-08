SELECT
    e.employee_name,
    p.project_name,
    pr.review_score
FROM employees AS e
INNER JOIN projects AS p
    ON e.employee_id = p.employee_id
LEFT JOIN performance_reviews AS pr
    ON p.project_id = pr.project_id;

