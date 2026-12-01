# -- MACK: This script file is yours to:
# Load training data.
# Configure 10-fold cross-validation.
# Tune decision tree using train().
# Generate CP optimization plot.
# Visualize final tuned tree.

# -- Loading packages
library(caret)
library(rpart)
library(rpart.plot)

# -- Loading and factoring training data
train_data <- read.csv("data/train_data.csv")
train_data$target <- factor(train_data$target,
                            levels = c(0,1),
                            labels = c("No_Disease", "Disease"))

# -- Cross Validation
set.seed(123)
cv_settings <- trainControl(method = "cv", number = 10)

# -- Find the best complexity parameter value
tuned_tree <- train(
  target~.,
  data = train_data,
  method = "rpart",
  trControl = cv_settings,
  tuneLength = 10
)

# -- Render the optimization plot
plot(tuned_tree, main = "Cross-Validation Accuracy vs. Complexity Parameter")
print(tuned_tree$bestTune)  # Find best CP value

# -- Visualize the tuned tree
rpart.plot(tuned_tree$finalModel)



