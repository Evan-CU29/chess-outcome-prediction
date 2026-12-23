-- Are some openings played more by the stronger or the weaker side?
-- If so, an opening's raw win rate partly reflects Elo, not the opening.
SELECT opening,
       COUNT(*) AS games,
       ROUND(AVG(elo_diff), 0) AS avg_elo_diff,
       ROUND(100.0 * AVG(white_win), 1) AS raw_white_win_pct,
       ROUND(100.0 * AVG(CASE WHEN ABS(elo_diff) <= 100 THEN white_win END), 1) AS even_game_white_win_pct
FROM clean_games
WHERE opening <> 'Other'
GROUP BY opening
ORDER BY avg_elo_diff DESC;
