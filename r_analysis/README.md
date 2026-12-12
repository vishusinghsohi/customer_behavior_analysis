# R statistical analysis and machine learning

This independent R workflow complements the existing Python/PostgreSQL/Power BI project. It uses the original CSV and does not require a database. The existing dashboard is unchanged.

## Run locally

Install R and Pandoc (included with RStudio/Posit Desktop in typical installations). In an R console:

```r
install.packages(c("dplyr", "ggplot2", "ranger", "cluster", "rmarkdown", "knitr"))
```

Open a terminal at the repository root:

```sh
Rscript r_analysis/run.R
```

Or open the repository root in RStudio and run `source("r_analysis/run.R")`.

The pipeline writes summary CSVs, PNG figures, an HTML report and session information to `r_analysis/outputs/`. On GitHub, the R analysis workflow also publishes these files as an artifact when it runs successfully.

## Method

- Independent data checks and category-median rating imputation for descriptive analysis; case-insensitive frequency mapping.
- ggplot2 exploratory visualization and group overlap checks.
- Welch t-test, Welch ANOVA and chi-square with Holm correction and selected effect estimates.
- Standardized K-means, k=2–6, silhouette selection and PCA visualization.
- Mean baseline, linear regression and random forest; fixed candidates, five-fold training CV, untouched 20% holdout, MAE/RMSE/R².
- Reproducible R Markdown report with limitations and conditional model conclusion.

No causal claims, customer lifetime value, churn or time forecasting are supported by this cross-sectional dataset. The data have limited overlap across gender, discount and subscription groups. The R models exclude outcome-derived cluster labels and checkout attributes; no claim of accuracy is made without execution results.
