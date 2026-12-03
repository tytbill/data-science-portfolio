# Walmart Food Sales Forecasting

*UC Berkeley · IEOR 242A · Team project design*

## Question

Can a next-week unit sales forecast improve a simulated stock target for a store and product?

## Data and scope

The design uses the [M5 Forecasting Accuracy data](https://www.kaggle.com/competitions/m5-forecasting-accuracy/data). The team's preliminary eligibility audit retained 150 food products across four California stores, for 600 item–store series. Daily sales are to be aggregated into retail weeks. Eligibility is determined on the training period so that future unit sales cannot influence which products enter the evaluation.

See the [data source and file guide](DATA.md) and the [calendar split audit](data-audit.csv). The audit verifies 265 complete development weeks, 12 complete holdout weeks, and two trailing days excluded because they fall in a partial week.

## Evaluation design

1. Compare last-week, trailing four-week mean, and seasonal-naive baselines with regression and tree-based candidates.
2. Construct features available before each forecast week and compare models on expanding time windows. Reserve a final 12-week holdout.
3. Compare forecast error and bias. Convert each forecast to a simulated stock target using validation residuals and compare shortages and leftovers across multiple penalty ratios.

My planned workstream covers feature engineering, baselines, time-based validation, and model comparison with another teammate.

## Decision assumptions

The data record observed sales. Stockouts may suppress those observations, and inventory, lead times, and actual stockout costs are unavailable. The stock-target exercise uses observed sales as a demand proxy, with hypothetical shortage-to-leftover penalty ratios. This case study currently documents the design and preliminary scope audit.

[Back to portfolio](../../README.md)
