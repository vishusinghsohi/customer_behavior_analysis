# Read the original CSV independently; do not require a database or Python.
raw <- read.csv("customer_shopping_behavior.csv", check.names = FALSE,
                fileEncoding = "UTF-8-BOM", na.strings = c("", "NA"))
names(raw) <- gsub("[^a-z0-9]+", "_", tolower(names(raw)))
names(raw) <- sub("_+$", "", names(raw))
names(raw)[names(raw) == "purchase_amount_usd"] <- "purchase_amount"
required_cols <- c("customer_id","age","gender","category","purchase_amount",
                   "review_rating","subscription_status","discount_applied",
                   "promo_code_used","previous_purchases","frequency_of_purchases","season")
stopifnot(all(required_cols %in% names(raw)), !anyNA(raw$customer_id),
          !anyDuplicated(raw$customer_id), nrow(raw) > 100)
frequency_map <- c("weekly"=7, "fortnightly"=14, "bi-weekly"=14,
                   "monthly"=30, "quarterly"=90, "every 3 months"=90, "annually"=365)
d <- raw %>%
  mutate(frequency_days = unname(frequency_map[tolower(trimws(frequency_of_purchases))]),
         age_group = cut(age, breaks = c(0, 29, 44, 59, Inf),
                         labels = c("18-29","30-44","45-59","60+")),
         repeat_buyer = factor(ifelse(previous_purchases > 5, "Yes", "No")),
         subscription_status = factor(subscription_status, levels=c("No","Yes")))
stopifnot(!anyNA(d[, c("age","purchase_amount","previous_purchases","frequency_days",
                      "age_group","repeat_buyer","subscription_status","category","season")]),
          all(d$purchase_amount >= 0), all(d$previous_purchases >= 0),
          all(d$discount_applied == d$promo_code_used))
# Ratings are imputed only for descriptive analysis; they never enter the model.
d <- d %>% group_by(category) %>%
  mutate(review_rating = ifelse(is.na(review_rating), median(review_rating, na.rm=TRUE),
                                review_rating)) %>% ungroup() %>%
  select(-promo_code_used)
stopifnot(!anyNA(d$review_rating))
quality <- data.frame(records=nrow(raw), original_columns=ncol(raw),
                      unique_customers=length(unique(raw$customer_id)),
                      missing_ratings=sum(is.na(raw$review_rating)),
                      missing_frequency_after_mapping=sum(is.na(d$frequency_days)),
                      duplicate_promo_field=TRUE)
write.csv(quality, file.path(out,"data_quality.csv"), row.names=FALSE)
