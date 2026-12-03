# M5 input data

Download the files from [M5 Forecasting – Accuracy on Kaggle](https://www.kaggle.com/competitions/m5-forecasting-accuracy/data) under the competition's [data terms](https://www.kaggle.com/competitions/m5-forecasting-accuracy/rules).

| File | Project use |
| --- | --- |
| `sales_train_evaluation.csv` | Master item–store unit sales, with 30,490 rows and daily columns `d_1` through `d_1941`. |
| `calendar.csv` | Maps day IDs to Walmart retail weeks and provides event and SNAP indicators. |
| `sell_prices.csv` | Weekly store–item prices, joined on store, item, and retail week. |

The validation sales file duplicates the first 1,913 daily columns of the evaluation sales file. Use the evaluation file as the master.

The project design uses the 265 complete weeks through day 1,855 for the development period and the next 12 complete weeks through day 1,939 for the holdout. Days 1,940–1,941 fall in a partial week. Preview the complete-week mapping with [the verified split summary](data-audit.csv).
