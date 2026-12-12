# Descriptive summaries, confounding diagnostics and reproducible graphics.
spend_summary <- d %>% group_by(subscription_status) %>%
  summarise(n=n(), mean_spend=mean(purchase_amount), median_spend=median(purchase_amount),
            sd_spend=sd(purchase_amount), .groups="drop")
write.csv(spend_summary, file.path(out,"subscription_spend.csv"), row.names=FALSE)
overlap <- d %>% count(gender, subscription_status, discount_applied)
write.csv(overlap, file.path(out,"group_overlap.csv"), row.names=FALSE)
correlations <- cor(d[, c("age","purchase_amount","previous_purchases","frequency_days","review_rating")])
write.csv(correlations, file.path(out,"correlations.csv"))
theme_set(theme_minimal(base_size=12))
save_plot <- function(plot, name) {
  ggsave(file.path(out,name), plot, width=8, height=5, dpi=150, bg="white")
}
save_plot(ggplot(d,aes(purchase_amount)) + geom_histogram(binwidth=5, fill="#277C86", color="white") +
          labs(title="Distribution of purchase amounts", x="Purchase amount (USD)", y="Records"),
          "spending_distribution.png")
save_plot(ggplot(d,aes(subscription_status,purchase_amount,fill=subscription_status)) +
          geom_boxplot(show.legend=FALSE) + labs(title="Spending by subscription status",
          x="Subscriber", y="Purchase amount (USD)"), "subscription_spending.png")
save_plot(ggplot(d,aes(age_group,purchase_amount,fill=age_group)) +
          geom_boxplot(show.legend=FALSE) + labs(title="Spending by age group",
          x="Age group", y="Purchase amount (USD)"), "age_spending.png")
