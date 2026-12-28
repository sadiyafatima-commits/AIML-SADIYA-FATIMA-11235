from sklearn.datasets import make_classification
from sklearn.tree import DecisionTreeClassifier
from sklearn.model_selection import train_test_split
from sklearn.metrics import accuracy_score

# Create dataset
X, y = make_classification(
    n_samples=200,
    n_features=5,
    random_state=42
)

X_train, X_test, y_train, y_test = train_test_split(
    X, y, test_size=0.3, random_state=42
)

# Different tree depths
depths = [1, 2, 5, 10, None]

for depth in depths:

    model = DecisionTreeClassifier(
        max_depth=depth,
        random_state=42
    )

    model.fit(X_train, y_train)

    train_prediction = model.predict(X_train)
    test_prediction = model.predict(X_test)

    train_accuracy = accuracy_score(
        y_train, train_prediction
    )

    test_accuracy = accuracy_score(
        y_test, test_prediction
    )

    print("\nTree Depth:", depth)
    print("Training Accuracy:", train_accuracy)
    print("Testing Accuracy:", test_accuracy)