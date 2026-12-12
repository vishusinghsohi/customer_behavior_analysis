# Report all prespecified holdout comparisons; use CV-selected model for conclusion.
y <- test$purchase_amount
metrics <- do.call(rbind,lapply(names(test_predictions),function(name) {
  p <- test_predictions[[name]]
  stopifnot(length(p)==length(y),all(is.finite(p)))
  data.frame(model=name,mae=mean(abs(y-p)),rmse=rmse(y,p),
             r_squared=1-sum((y-p)^2)/sum((y-mean(y))^2),
             selected_by_cv=name==selected)
}))
write.csv(metrics,file.path(out,"holdout_metrics.csv"),row.names=FALSE)
write.csv(data.frame(training=nrow(train),holdout=nrow(test),seed=42),
          file.path(out,"model_split.csv"),row.names=FALSE)
p <- test_predictions[[selected]]
save_plot(ggplot(data.frame(actual=y,predicted=p),aes(actual,predicted)) +
          geom_point(alpha=.35,color="#277C86") + geom_abline(slope=1,intercept=0,linetype=2) +
          coord_equal() + labs(title=paste("Holdout predictions:",selected),
          x="Actual purchase amount (USD)",y="Predicted purchase amount (USD)"),
          "holdout_predictions.png")
print(quality); print(results); print(effects); print(scores); print(profiles)
print(cv_summary); print(metrics)
