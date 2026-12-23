-- Build one clean row per decisive game.
-- 1. Remove duplicate games (the same id appears more than once in the raw file).
-- 2. Keep only the main opening name, the text before the first ':', '|' or '#'.
-- 3. Drop draws, since there is no winner to predict.
-- 4. Keep the 15 most common openings and call the rest 'Other'.
DROP TABLE IF EXISTS clean_games;

CREATE TABLE clean_games AS
WITH numbered AS (
    SELECT *,
           rowid AS row_order,
           ROW_NUMBER() OVER (PARTITION BY id ORDER BY rowid) AS copy_number,
           REPLACE(REPLACE(opening_name, '|', ':'), '#', ':') || ':' AS name_with_colon
    FROM raw_games
),
unique_games AS (
    SELECT row_order, winner, turns, rated, increment_code, white_rating, black_rating,
           TRIM(SUBSTR(name_with_colon, 1, INSTR(name_with_colon, ':') - 1)) AS main_opening
    FROM numbered
    WHERE copy_number = 1
),
top_openings AS (
    SELECT main_opening
    FROM unique_games
    GROUP BY main_opening
    ORDER BY COUNT(*) DESC
    LIMIT 15
)
SELECT g.row_order,
       CASE WHEN t.main_opening IS NULL THEN 'Other' ELSE g.main_opening END AS opening,
       g.white_rating - g.black_rating AS elo_diff,
       CASE WHEN g.winner = 'white' THEN 1 ELSE 0 END AS white_win,
       g.turns,
       g.rated,
       CAST(SUBSTR(g.increment_code, 1, INSTR(g.increment_code, '+') - 1) AS INTEGER) AS start_minutes
FROM unique_games AS g
LEFT JOIN top_openings AS t ON g.main_opening = t.main_opening
WHERE g.winner <> 'draw'
ORDER BY g.row_order;
