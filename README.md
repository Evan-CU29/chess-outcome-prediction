# Chess Outcome Prediction

Does a chess opening affect who wins, or is it mostly Elo? This project tests both on 18,225 Lichess games. It began as a final project for INFO 1998 at Cornell.

![White's win rate by Elo difference for three openings](graph3.png)

## Results

Logistic regression accuracy on a held-out 20% of games:

| Model uses | Accuracy |
|---|---|
| Baseline (always guess white wins) | 52.4% |
| Opening only | 53.7% |
| Elo only | 66.1% |
| Elo + opening | 65.7% |

Once the model knows the Elo difference, adding the opening does not improve its predictions.

## Run it

1. Download `games.csv` from the [Chess Game Dataset](https://www.kaggle.com/datasets/datasnaek/chess) into this folder.
2. Run `pip install pandas matplotlib seaborn scikit-learn notebook`.
3. Open `chess_outcome_prediction.ipynb` and run all cells.

## AI use

Built with Claude, which wrote most of the code and helped choose the models, graphs and cleaning steps. The question, dataset, hypothesis and interpretation are mine.
