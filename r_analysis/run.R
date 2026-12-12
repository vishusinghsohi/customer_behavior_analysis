# Run from the repository root: Rscript r_analysis/run.R
required <- c("dplyr", "ggplot2", "ranger", "cluster", "rmarkdown", "knitr")
missing <- required[!vapply(required, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing)) stop("Install packages: ", paste(missing, collapse = ", "))
suppressPackageStartupMessages({library(dplyr); library(ggplot2)})
options(stringsAsFactors = FALSE)
set.seed(42)
out <- "r_analysis/outputs"
dir.create(out, recursive = TRUE, showWarnings = FALSE)
for (script in c("01_data_preparation.R", "02_exploratory_analysis.R",
                 "03_hypothesis_testing.R", "04_customer_segmentation.R",
                 "05_predictive_modeling.R", "06_model_evaluation.R")) {
  message("Running ", script)
  source(file.path("r_analysis", script), local = FALSE)
}
writeLines(capture.output(sessionInfo()), file.path(out, "session_info.txt"))
rmarkdown::render("r_analysis/customer_analysis_report.Rmd",
                  output_dir = normalizePath(out), quiet = TRUE,
                  envir = new.env(parent = globalenv()))
message("Analysis complete: ", out)
