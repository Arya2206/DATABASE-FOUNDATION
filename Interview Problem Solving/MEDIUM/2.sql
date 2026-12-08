SELECT
    player_id,
    player_name
FROM players
WHERE player_id IN (
    SELECT player_id
    FROM scores
    WHERE score > 3000
)
ORDER BY player_id ASC;

