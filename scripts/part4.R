# Load testing data.
test_data <- read.csv("data/test_data.csv")
#Check the test_data set
dim(test_data)
head(test_data)
table(test_data$target)
# Generate predictions.
predictions <- predict(tuned_tree, newdata = test_data)
# Create confusion table.
confusion_matrix <- table(Predicted = predictions, Actual = test_data$target)
# Calculate accuracy.
accuracy <- sum(diag(confusion_matrix))/sum(confusion_matrix)
# Calculate sensitivity and specificity.
specificity <- 15/(15+12)
sensitivity <- 28/(28+4)