# Unsupervised descriptive segmentation on observed shopping behavior.
features <- c("purchase_amount","previous_purchases","frequency_days")
x <- scale(as.data.frame(d[,features]))
stopifnot(all(is.finite(x)))
distances <- dist(x)
set.seed(42)
candidates <- lapply(2:6, function(k) kmeans(x,centers=k,nstart=25,iter.max=100))
scores <- data.frame(k=2:6,
  within_ss=vapply(candidates,function(m) m$tot.withinss,numeric(1)),
  silhouette=vapply(candidates,function(m) mean(cluster::silhouette(m$cluster,distances)[,3]),numeric(1)))
best <- which.max(scores$silhouette)
d$segment <- factor(candidates[[best]]$cluster)
profiles <- d %>% group_by(segment) %>%
  summarise(n=n(),mean_spend=mean(purchase_amount),mean_previous=mean(previous_purchases),
            mean_frequency_days=mean(frequency_days),.groups="drop")
stopifnot(sum(profiles$n)==nrow(d))
write.csv(scores,file.path(out,"cluster_selection.csv"),row.names=FALSE)
write.csv(profiles,file.path(out,"cluster_profiles.csv"),row.names=FALSE)
save_plot(ggplot(scores,aes(k,silhouette)) + geom_line(color="#277C86") +
          geom_point(size=3) + scale_x_continuous(breaks=2:6) +
          labs(title="Cluster selection",x="Number of clusters",y="Mean silhouette"),
          "cluster_selection.png")
pcs <- prcomp(x, center=FALSE, scale.=FALSE)$x
projection <- data.frame(PC1=pcs[,1],PC2=pcs[,2],segment=d$segment)
save_plot(ggplot(projection,aes(PC1,PC2,color=segment)) + geom_point(alpha=.45) +
          labs(title="Customer segments (PCA projection)",color="Segment"),
          "customer_segments.png")
