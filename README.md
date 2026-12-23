# Chess Outcome Prediction

Does a chess opening affect who wins, or is it mostly Elo? This project tests both on 18,225 Lichess games, using SQL for the cleaning and analysis and Python for the models.

![White's win rate by Elo difference for three openings](elo_and_opening.png)

## Answer

It is mostly Elo. Once the model knows the Elo difference, adding the opening does not improve its predictions.

| Model uses | Accuracy | AUC |
|---|---|---|
| Baseline (always guess white wins) | 52.4% | 0.500 |
| Opening only | 53.7% | 0.531 |
| Elo only | 66.1% | 0.725 |
| Elo + opening | 65.7% | 0.723 |

These are logistic regression results on a held-out 20% of games. The 0.4-point gap between the last two rows is noise: its 95% bootstrap interval is -1.1 to 0.4 points.

## Other findings

- The higher rated player wins 52% of games when the gap is under 50 points, and 86% when it is 400 or more.
- Among games within 100 Elo points, only 2 of the 15 most common openings differ clearly from the average: the Philidor Defense (white wins 58%) and the Van't Kruijs Opening (white wins 36%).
- Raw win rates by opening are misleading, because stronger players choose some openings more often than others.

![White's win rate by opening with 95% confidence intervals](opening_win_rates.png)

## Files

| File | What it does |
|---|---|
| `chess_outcome_prediction.ipynb` | The full analysis, from raw data to results |
| `sql/01_clean_games.sql` | Removes duplicates and draws, and groups openings (window function, CTEs, join) |
| `sql/02_favorite_win_rate.sql` | Win rate of the higher rated player by rating gap |
| `sql/03_opening_win_rates.sql` | Openings ranked by win rate in even games |
| `sql/04_opening_elo_mix.sql` | Which openings are played by the stronger side |

## How to run

1. Download `games.csv` from the [Chess Game Dataset](https://www.kaggle.com/datasets/datasnaek/chess) into this folder.
2. Run `pip install -r requirements.txt`.
3. Open `chess_outcome_prediction.ipynb` and run all cells.

## AI use

Built with Claude, which wrote most of the code, including the SQL queries and the bootstrap, and helped choose the models, graphs and cleaning steps. The question, dataset and hypothesis are mine.
