# Business recommendations & data-driven decisions

**Audience:** Retail management, marketing, analytics and data science stakeholders  
**Scope:** Portfolio case study based on 3,900 observed purchases, not a live retailer engagement.  
**Evidence:** [Verified statistical and model results](r_analysis_results.md) · [R execution logs](https://github.com/vishusinghsohi/customer_behavior_analysis/actions/runs/48932058578) · [R source code](../r_analysis/)

## Executive summary

The data show two descriptive shopping-frequency groups, but little evidence that subscription status or age groups explain purchase value. The mean baseline won training cross-validation; linear regression and random forest did not demonstrate meaningful predictive gains. Management should prioritize controlled marketing experiments and better data collection rather than deploy individual spending predictions.

## Evidence-to-decision matrix

| Priority | Business question | Verified evidence | Proposed management decision | Success measures |
|---|---|---|---|---|
| P1 | Can membership increase spending? | Subscribers $59.49 vs non-subscribers $59.87; Welch p=0.6603, Holm p=1.000; unadjusted 95% CI for difference: -$2.04 to +$1.29. | Do not assume membership raises spending. Randomize a membership-benefit offer among eligible non-subscribers. | Subscription conversion, incremental contribution margin per eligible customer, unsubscribe rate. |
| P1 | How should marketing reach different shoppers? | K-means: 3,328 more frequent shoppers (85.3%; mean reported interval 41.7 days) and 572 annual shoppers (14.7%; 365 days); silhouette 0.4433. | Pilot loyalty or replenishment messages for frequent shoppers and re-engagement messages for annual shoppers. | Repeat purchase, reactivation, incremental margin, campaign opt-outs. |
| P2 | Should spending campaigns target age groups? | Welch ANOVA raw p=0.9148; Holm p=1.000. | Do not make spending-based age targeting the default. Test behavior-based targeting against a broad campaign. | Incremental conversion and margin per eligible customer, group-level outcomes. |
| P1 | Should a purchase prediction model be deployed? | Baseline holdout RMSE $23.01; linear $22.97; random forest $23.72. Baseline selected by five-fold training CV. | No-go for individual purchase prediction. Retain descriptive reporting and a simple benchmark. | Future temporal holdout RMSE and MAE versus baseline; business lift and operating cost before deployment. |
| P1 | Can discounts, subscriptions or retention be evaluated causally? | All subscribers are male and use discounts; no dated transaction histories; repeat-buyer proxy vs subscription Holm p=0.0720. | Collect representative data and randomized offer exposure, with repeated transactions and timestamps. Do not infer causal effects or churn from this dataset. | Data completeness, customer coverage, offer assignment integrity, history coverage. |

P1 = first priority, P2 = secondary. These priorities are proposed, not approved business commitments.

## Proposed experiment: subscription benefit offer

- **Question:** Does offering a new membership benefit increase net contribution margin per eligible customer?
- **Design:** Randomize consenting/eligible non-subscribers at the customer level into existing experience (control) and new offer (treatment). Analyze all assigned customers according to original assignment (intention-to-treat).
- **Primary metric:** Contribution margin per assigned customer over a prespecified follow-up period, including incentive and variable fulfillment costs.
- **Secondary metrics:** Subscription conversion and repeat purchase rate. Guardrails: unsubscribe/complaint rates and incentive cost.
- **Before launch:** Choose a minimum economically meaningful effect, estimate variance and required sample size from pilot data, fix duration and analysis plan, and check randomization balance. No sample size or lift target is claimed because cost and historical outcome variance are unavailable.
- **Decision rule:** Roll out only if the prespecified analysis supports a practically meaningful positive margin effect and guardrails are met; otherwise revise or stop. The experiment is proposed, not executed.

## KPI definitions

| KPI | Definition | Available in current data? |
|---|---|---|
| Subscription share | Subscribers / unique customers | Yes: 27%; not a conversion rate |
| Mean purchase value | Sum of purchase amounts / purchase records | Yes |
| Subscription conversion | Newly subscribed eligible assigned customers / eligible assigned customers | No; requires experiment and dates |
| Repeat purchase rate | Eligible customers with another purchase during a fixed window / eligible customers | No; requires dated histories |
| Reactivation rate | Previously inactive eligible customers purchasing in the window / eligible inactive customers | No; requires inactivity definition and histories |
| Incremental contribution margin per customer | Mean net contribution margin in treatment minus control | No; requires cost and randomized assignment |
| Predictive RMSE | Square root of mean squared purchase prediction errors on holdout | Yes; see verified results |

## Implementation and monitoring plan

| Stage | Suggested owner | Deliverable | Decision gate |
|---|---|---|---|
| 1. Data readiness | Data engineering + analytics | Dated transactions, pseudonymous customer IDs, cost, consent and offer-exposure fields | Confirm quality, representativeness and access controls |
| 2. Experiment design | Data scientist + marketing | Prespecified metrics, sample size, randomization and guardrails | Approve economics and experiment validity |
| 3. Pilot | Marketing + analytics | Controlled campaign and monitoring report | Review margin effect and guardrails |
| 4. Review | Management | Scale, revise or stop decision based on evidence | No rollout on unsupported uplift claims |

## Limitations and interpretation

Failure to reject a null hypothesis does not establish that groups are identical. The clusters are descriptive and largely driven by reported frequency. The source has unknown sampling provenance, limited group overlap, no purchase timestamps and one row per customer; it cannot establish causality or customer lifetime behavior. The predictive split is random, not temporal. The Power BI dashboard provides descriptive reporting; the R report is separate. No campaigns have been run and no financial benefit is claimed.

## Recruiter takeaway

This project demonstrates the complete path from data preparation and statistical inference to model validation, business recommendations and a measurable experiment proposal. It also demonstrates when *not* to deploy a model.
