# Chess Outcome Prediction

Does a chess opening affect who wins, or is it mostly Elo? This project tests both on 18,225 Lichess games. 

![White's win rate by Elo difference for three openings](graph3.png)

## Results

Based on logistic regression accuracy, we see the following from a held-out 20% of games:

| Model uses | Accuracy |
|---|---|
| Baseline (always guess white wins) | 52.4% |
| Opening only | 53.7% |
| Elo only | 66.1% |
| Elo + opening | 65.7% |

Once the model knows the Elo difference, adding the opening does not improve its predictions.

## How to run:

1. Download `games.csv` from the [Chess Game Dataset](https://www.kaggle.com/datasets/datasnaek/chess) into this folder.
2. Run `pip install pandas matplotlib seaborn scikit-learn notebook`.
3. Open `chess_outcome_prediction.ipynb` and run all cells.

## AI use

Claude assisted with debugging, cleaning, and choosing the models and steps. Claude also helped with advanced syntax and functions. The question, dataset, hypothesis, interpretation, modeling work, graphs, and regression are mine. Claude also helped polish my raw code, which was choppy. 
