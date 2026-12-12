# Predict observed purchase value using only assumed pre-purchase features.
# Exclude ID, review rating, discount/promo, shipping/payment and derived segments.
# Category and season are assumed known at browsing time; this is not forecasting.
model_data <- as.data.frame(d[,c("purchase_amount","age","previous_purchases",
                               "frequency_days","category","season")])
model_data$category <- factor(model_data$category)
model_data$season <- factor(model_data$season)
set.seed(42)
train_ids <- sample(seq_len(nrow(model_data)),floor(.8*nrow(model_data)))
train <- model_data[train_ids,]
test <- model_data[-train_ids,]
stopifnot(nrow(train)+nrow(test)==nrow(d), !anyNA(model_data))
formula_spend <- purchase_amount ~ .
predict_models <- function(training, validation, seed) {
  linear <- lm(formula_spend,data=training)
  forest <- ranger::ranger(formula_spend,data=training,num.trees=300,
                           mtry=3,min.node.size=10,seed=seed,num.threads=1)
  list(baseline=rep(mean(training$purchase_amount),nrow(validation)),
       linear=as.numeric(predict(linear,newdata=validation)),
       random_forest=predict(forest,data=validation)$predictions)
}
rmse <- function(y,p) sqrt(mean((y-p)^2))
# Same five folds for each fixed candidate; holdout not used for selection.
set.seed(43)
folds <- sample(rep(1:5,length.out=nrow(train)))
cv <- do.call(rbind,lapply(1:5,function(i) {
  validation <- train[folds==i,]
  p <- predict_models(train[folds!=i,],validation,100+i)
  data.frame(fold=i,model=names(p),
             rmse=vapply(p,function(z) rmse(validation$purchase_amount,z),numeric(1)),
             sse=vapply(p,function(z) sum((validation$purchase_amount-z)^2),numeric(1)),
             n=nrow(validation))
}))
cv_summary <- cv %>% group_by(model) %>%
  summarise(cv_rmse=sqrt(sum(sse)/sum(n)),.groups="drop") %>% arrange(cv_rmse)
selected <- cv_summary$model[1]
write.csv(cv,file.path(out,"cross_validation_folds.csv"),row.names=FALSE)
write.csv(cv_summary,file.path(out,"cross_validation_summary.csv"),row.names=FALSE)
test_predictions <- predict_models(train,test,142)
