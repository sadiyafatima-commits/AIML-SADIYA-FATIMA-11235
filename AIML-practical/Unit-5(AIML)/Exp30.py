from sklearn.metrics import (
    confusion_matrix,
    accuracy_score,
    precision_score,
    recall_score,
    f1_score
)

# Actual values
y_actual = [1, 0, 1, 1, 0, 1, 0, 0]

# Predicted values
y_predicted = [1, 0, 1, 0, 0, 1, 1, 0]

# Confusion Matrix
cm = confusion_matrix(y_actual, y_predicted)

print("Confusion Matrix:")
print(cm)

# Calculate metrics
accuracy = accuracy_score(y_actual, y_predicted)

precision = precision_score(
    y_actual, y_predicted, zero_division=0
)

recall = recall_score(
    y_actual, y_predicted, zero_division=0
)

f1 = f1_score(
    y_actual, y_predicted, zero_division=0
)

print("\nAccuracy:", accuracy)
print("Precision:", precision)
print("Recall:", recall)
print("F1 Score:", f1)
