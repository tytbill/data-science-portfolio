# Walmart Food Sales Forecasting

*UC Berkeley IEOR 242A · Team 7 · Fall 2026*

We forecast next-week sales and tested how forecast choice affected simulated opening-stock targets. The final holdout covered 150 food items across four California stores, or 600 item–store series and 7,200 weekly observations.

I worked with a teammate on forecasting features, time-ordered validation, and model comparisons. Features included lagged sales, rolling statistics, calendar events, and prior-week prices. The team compared simple and seasonal baselines with regularized regression and tree-based models on the same 12-week test window.

| Forecast | Test WAPE | Change in simulated stocking loss at 4:1 vs. four-week mean |
| --- | ---: | ---: |
| Four-week mean | 33.98% | Baseline |
| Random Forest | **32.19%** | −6.56% |
| Gradient Boosting | 32.32% | **−6.96%** |

Random Forest was most accurate. Gradient Boosting produced the lowest simulated loss when a unit short cost four times as much as a leftover unit. Each model received its own residual-based stocking buffer, estimated on validation weeks before test scoring.

Observed sales served as a demand proxy. The [M5 data](https://www.kaggle.com/competitions/m5-forecasting-accuracy/data) lack actual inventory, lead times, and stocking costs, so the loss estimates are scenario results. See the [data guide](DATA.md) and [calendar audit](data-audit.csv).

[Back to portfolio](../../README.md)
