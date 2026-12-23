-- How often does the higher rated player win, and does a bigger gap help more?
SELECT CASE
           WHEN ABS(elo_diff) < 50  THEN '1. under 50'
           WHEN ABS(elo_diff) < 100 THEN '2. 50 to 99'
           WHEN ABS(elo_diff) < 200 THEN '3. 100 to 199'
           WHEN ABS(elo_diff) < 400 THEN '4. 200 to 399'
           ELSE                          '5. 400 or more'
       END AS elo_gap,
       COUNT(*) AS games,
       ROUND(100.0 * AVG(CASE WHEN elo_diff > 0 THEN white_win ELSE 1 - white_win END), 1) AS favorite_win_pct
FROM clean_games
WHERE elo_diff <> 0
GROUP BY elo_gap
ORDER BY elo_gap;
