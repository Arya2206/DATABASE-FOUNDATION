-- Write your query here
SELECT
    d.donation_id,
    d.reserve_id,
    d.donor_name,
    d.amount,
    (
        SELECT SUM(d2.amount)
        FROM donations AS d2
        WHERE d2.reserve_id = d.reserve_id
    ) AS total_funds_received
FROM donations AS d
ORDER BY d.donation_id;

