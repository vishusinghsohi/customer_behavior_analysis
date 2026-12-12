# Two-sided exploratory tests; Holm adjustment across three questions.
sub_yes <- d$purchase_amount[d$subscription_status=="Yes"]
sub_no <- d$purchase_amount[d$subscription_status=="No"]
tt <- t.test(sub_yes, sub_no)
# Welch's one-way ANOVA allows unequal group variances.
aa <- oneway.test(purchase_amount ~ age_group, data=d, var.equal=FALSE)
tab <- table(d$repeat_buyer,d$subscription_status)
chi <- chisq.test(tab, correct=FALSE)
stopifnot(all(chi$expected >= 5))
results <- data.frame(
  question=c("Subscriber vs non-subscriber spending","Spending across age groups",
             "Repeat buyer vs subscription status"),
  method=c("Welch t-test","Welch ANOVA","Pearson chi-square"),
  statistic=c(unname(tt$statistic),unname(aa$statistic),unname(chi$statistic)),
  p_value=c(tt$p.value,aa$p.value,chi$p.value))
results$holm_p <- p.adjust(results$p_value, method="holm")
write.csv(results,file.path(out,"hypothesis_tests.csv"),row.names=FALSE)
effects <- data.frame(mean_difference_usd=mean(sub_yes)-mean(sub_no),
                      ci_lower=tt$conf.int[1],ci_upper=tt$conf.int[2],
                      cramers_v=sqrt(unname(chi$statistic)/(sum(tab)*min(dim(tab)-1))))
write.csv(effects,file.path(out,"effect_sizes.csv"),row.names=FALSE)
write.csv(as.data.frame(tab),file.path(out,"repeat_subscription_counts.csv"),row.names=FALSE)
# No causal inference: subscription, gender and discount use have limited overlap.
