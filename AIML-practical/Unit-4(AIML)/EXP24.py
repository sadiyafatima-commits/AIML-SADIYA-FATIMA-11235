import pandas as pd
from sklearn.datasets import load_iris

# Load Iris dataset
iris = load_iris()

df = pd.DataFrame(
    iris.data,
    columns=iris.feature_names
)

df["Species"] = [
    iris.target_names[i]
    for i in iris.target
]

# Display dataset
print("Original Dataset:")
print(df.head())

# Categorization
def category(value):
    if value < 5:
        return "Low"
    elif value < 6:
        return "Medium"
    else:
        return "High"

df["Petal Category"] = df[
    "petal length (cm)"
].apply(category)

print("\nCategorized Dataset:")
print(df.head())

# Save dataset
df.to_csv("iris_dataset.csv", index=False)

print("\nDataset saved successfully!")