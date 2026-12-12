# Customer Shopping Behavior Analysis & Predictive Modeling

[![R analysis](https://github.com/vishusinghsohi/customer_behavior_analysis/actions/workflows/r-analysis.yml/badge.svg)](https://github.com/vishusinghsohi/customer_behavior_analysis/actions/workflows/r-analysis.yml)

**Tech stack:** R · Python · PostgreSQL · Power BI · dplyr · ggplot2 · ranger · R Markdown

[Business recommendations & decision brief](docs/business_recommendations.md) · [Verified results](docs/r_analysis_results.md) · [R source code](r_analysis/) · [Successful execution and report](https://github.com/vishusinghsohi/customer_behavior_analysis/actions/runs/48932058578)

## What this project does

This project looks at **3,900 customer purchases** to help a retailer understand what customers buy and how they shop. It uses Python to prepare the data, PostgreSQL to answer business questions, and Power BI to show results in an interactive dashboard. An independent R workflow extends the descriptive analysis with statistical inference, customer segmentation and predictive modeling.

**Main question:** How can a retailer use purchase data to improve customer engagement and make better marketing and product decisions?

## What the data contains

The source file, `customer_shopping_behavior.csv`, has 3,900 rows and 18 columns. Each row represents a purchase. The columns describe:

- The customer: age, gender, location, and subscription status
- The purchase: item, category, amount, season, size, and color
- The shopping experience: discount use, previous purchases, purchase frequency, rating, shipping type, and payment method

There are **37 missing review ratings**. The project fills them using the median rating for the product category. It also standardizes column names, removes a duplicate promotion field after checking it against the discount field, and adds age-group and purchase-frequency features.

> Check the dataset’s license and attribution requirements before sharing or redistributing the source data.

## What the project includes

1. **Prepare the data** in a Jupyter notebook using Python and Pandas.
2. **Store the cleaned data** in a PostgreSQL database table named `customer`.
3. **Analyze customer behavior** with SQL, including spending, discounts, ratings, shipping, subscriptions, repeat purchases, and popular products.
4. **Explore the results** in an interactive Power BI dashboard.
5. **Run statistical and predictive analysis** in R: hypothesis testing, K-means, cross-validation and held-out model evaluation.
6. **Share findings** through the Power BI dashboard and reproducible R Markdown report.

## Verified R findings

| Analysis | Result |
|---|---|
| Hypothesis testing | No test significant at 5% after Holm adjustment |
| Customer segmentation | 2 clusters; silhouette 0.4433 |
| Mean baseline | Holdout RMSE $23.01 |
| Linear regression | Holdout RMSE $22.97, R² 0.0031 |
| Random forest | Holdout RMSE $23.72, R² -0.0631 |

The mean baseline was selected by training cross-validation; more complex models did not show meaningful predictive gains. See the [full verified findings](docs/r_analysis_results.md) for interpretation and reproducibility details.

## Business recommendations and decision-making

| Evidence | Proposed decision |
|---|---|
| No significant subscriber spending difference | Test membership benefits through a controlled experiment rather than assume uplift |
| Two shopping-frequency segments | Pilot loyalty and re-engagement campaigns with measurable KPIs |
| No meaningful model gain over baseline | Do not deploy individual spending prediction; improve data first |

Read the [management decision brief](docs/business_recommendations.md) for evidence, prioritized actions, KPI definitions, experiment design and decision gates. These actions are proposed, not implemented at a retailer.

## Architecture

```mermaid
flowchart LR
    A[Customer CSV] --> B[Python / Pandas]
    B --> C[PostgreSQL / SQL]
    C --> D[Power BI dashboard]
    A --> E[R data preparation]
    E --> F[EDA and hypothesis testing]
    E --> G[K-means segmentation]
    E --> H[Regression and random forest]
    H --> I[Cross-validation and holdout evaluation]
    F --> J[R Markdown report]
    G --> J
    I --> J
    D --> K[Business recommendations and decision brief]
    J --> K
    K --> L[Proposed experiments and KPI monitoring]
```

## Project files

| File | What it is for |
| --- | --- |
| `customer_shopping_behavior.csv` | Original purchase data |
| `Customer_Shopping_Behavior_Analysis.ipynb` | Data inspection, cleaning, feature creation, and database loading |
| `customer_behavior_sql_queries.sql` | SQL questions and analysis queries |
| `Customer_Behavior_Dashboard.pbix` | Interactive Power BI dashboard |
| [`r_analysis/`](r_analysis/) | R statistical analysis, machine learning and reproducible report |
| [`docs/r_analysis_results.md`](docs/r_analysis_results.md) | Verified statistical and model findings |
| [`docs/business_recommendations.md`](docs/business_recommendations.md) | Management decisions, KPIs and experiment proposal |

## Run the analysis

### 1. Install Python packages

Create a virtual environment, activate it, and install the packages:

```bash
python -m venv .venv
```

macOS or Linux:

```bash
source .venv/bin/activate
```

Windows PowerShell:

```powershell
.venv\Scripts\Activate.ps1
```

Then install the required packages:

```bash
pip install pandas sqlalchemy psycopg2-binary jupyter
```

### 2. Add the data and open the notebook

Put `customer_shopping_behavior.csv` in your working folder. The notebook currently uses a computer-specific file path, so update that path if needed.

Start Jupyter:

```bash
jupyter notebook
```

Open `Customer_Shopping_Behavior_Analysis.ipynb` and run the cells in order.

### 3. Set up PostgreSQL

Install and start PostgreSQL, then create a database called `customer_behavior` (or update the notebook’s connection settings). Set your own database username, password, host, and port. Keep passwords out of the notebook and source control; use environment variables or a local configuration file that is not committed.

The notebook writes the prepared data to a table called `customer`. Once it finishes, run `customer_behavior_sql_queries.sql` in pgAdmin’s Query Tool or with `psql`.

### 4. Open the dashboard

Open `Customer_Behavior_Dashboard.pbix` in Power BI Desktop. If Power BI asks for a PostgreSQL connection, update the data source settings and refresh the dashboard.

### 5. Run the R data science extension

See [R analysis instructions](r_analysis/README.md). Install R and the documented packages, then run `Rscript r_analysis/run.R` from the repository root. The workflow generates statistical tests, cluster profiles, cross-validation and holdout metrics, plots and an HTML report. [GitHub Actions](../../actions) provides the automated analysis and downloadable outputs when a run succeeds.

The R workflow uses the original CSV independently of Python and PostgreSQL; the existing Power BI dashboard is not changed. Statistical associations are not causal, and model performance must be assessed against a mean baseline.

## Important limits

This dataset has no purchase dates, so it cannot show changes over time. The analysis describes patterns in the available records; it does not prove that one factor caused another. Interpret results within the limits of the dataset and its fields.
