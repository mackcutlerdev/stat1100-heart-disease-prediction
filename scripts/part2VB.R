

#PART2----------
set.seed(123)

train_index <- createDataPartition (heart_data$target, p=0.80, list=FALSE)

train_data <-heart_data[train_index,]
test_data <- heart_data[-train_index,]