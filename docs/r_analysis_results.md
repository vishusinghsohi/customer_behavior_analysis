# Verified R analysis results

[Successful GitHub Actions run](https://github.com/vishusinghsohi/customer_behavior_analysis/actions/runs/48932058578) · [Download HTML report, charts and CSV outputs](https://github.com/vishusinghsohi/customer_behavior_analysis/actions/runs/48932058578/artifacts/16598896012)

Executed December 12, 2026, using source commit `e26ee24e62fbd1279acb24b380e20293f938b50b`. All six analysis stages, report rendering and output verification passed. Results below are transcribed from the verified run logs, with rounding for readability. The artifact contains 21 files and expires March 12, 2027; regenerate it with the instructions in [R analysis](../r_analysis/README.md).

## Data quality and descriptive statistics

- 3,900 unique customers, 18 original columns, 37 missing ratings imputed by category median.
- All purchase frequency labels mapped; duplicate promo field removed.
- Subscribers: 1,053, average purchase $59.49. Non-subscribers: 2,847, average $59.87.
- All subscribers are male and used a discount; group overlap is limited.

## Statistical inference

| Question | Method | Statistic | Raw p | Holm-adjusted p |
|---|---|---:|---:|---:|
| Subscriber spending | Welch t-test | -0.4396 | 0.6603 | 1.0000 |
| Age-group spending | Welch ANOVA | 0.1728 | 0.9148 | 1.0000 |
| Repeat buying and subscription | Pearson chi-square | 5.0946 | 0.0240 | 0.0720 |

None meets the 5% threshold after adjustment. The estimated subscriber minus non-subscriber mean difference is -$0.37 (unadjusted 95% confidence interval: -$2.04 to +$1.29). Cramer's V for repeat buying and subscription is 0.0361, a small association. Failure to reject a null hypothesis does not prove equality; these are exploratory, non-causal comparisons.

## Customer segmentation

| k | Mean silhouette |
|---:|---:|
| 2 | 0.4433 |
| 3 | 0.3477 |
| 4 | 0.3585 |
| 5 | 0.3739 |
| 6 | 0.3716 |

Two clusters had the highest silhouette among the candidates.

| Descriptive segment | Customers | Mean purchase (USD) | Mean previous purchases | Mean reported interval (days) |
|---|---:|---:|---:|---:|
| More frequent shoppers | 3,328 | 59.7 | 25.5 | 41.7 |
| Annual shoppers | 572 | 60.2 | 24.6 | 365 |

These labels are descriptive, not independently validated personas. Frequency dominates the separation; the two groups have similar average spending.

## Predictive modeling

Training: 3,120 records; holdout: 780 records. Five-fold training cross-validation selected the mean baseline over linear regression and random forest. The test set was not used for selection.

| Model | Holdout MAE (USD) | Holdout RMSE (USD) | Holdout R² | Selected by CV |
|---|---:|---:|---:|---|
| Mean baseline | 19.6598 | 23.0123 | -0.000425 | Yes |
| Linear regression | 19.6394 | 22.9719 | 0.003083 | No |
| Random forest | 20.0418 | 23.7224 | -0.063117 | No |

Linear regression's tiny holdout improvement does not establish a meaningful advantage; random forest performed worse. The preselected baseline is preferred for this dataset. No operational prediction deployment is justified.

## Business recommendations

See the [dedicated management decision brief](business_recommendations.md) for prioritized recommendations, KPIs, proposed experiment design and implementation gates.

Use the segments to frame marketing experiments rather than to predict individual purchase values. Test whether subscriber benefits or re-engagement offers improve outcomes in a controlled experiment. Collect dated transactions and stronger pre-purchase attributes before developing retention or forecasting models. The existing Power BI dashboard remains the descriptive reporting interface; R outputs are separate.

## Reproduce

Install dependencies as described in [R analysis](../r_analysis/README.md), then from the repository root run:

```sh
Rscript r_analysis/run.R
```

Results, figures and the self-contained HTML report are generated under `r_analysis/outputs/`. The run logs also retain the model metrics.
