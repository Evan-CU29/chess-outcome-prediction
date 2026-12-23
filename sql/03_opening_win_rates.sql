-- White's win rate by opening in even games (players within 100 Elo),
-- ranked, and compared with the average over all even games.
WITH even_games AS (
    SELECT opening, white_win
    FROM clean_games
    WHERE ABS(elo_diff) <= 100
),
by_opening AS (
    SELECT opening, COUNT(*) AS games, SUM(white_win) AS white_wins, AVG(white_win) AS win_rate
    FROM even_games
    WHERE opening <> 'Other'
    GROUP BY opening
)
SELECT RANK() OVER (ORDER BY win_rate DESC) AS win_rank,
       opening,
       games,
       white_wins,
       ROUND(100 * win_rate, 1) AS white_win_pct,
       ROUND(100 * (win_rate - (SELECT AVG(white_win) FROM even_games)), 1) AS points_vs_average
FROM by_opening
ORDER BY win_rank;
