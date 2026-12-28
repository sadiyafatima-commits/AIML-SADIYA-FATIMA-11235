from sklearn.tree import DecisionTreeClassifier

# Dataset
# Income, Credit Score, Loan Approval
X = [
    [50000, 750],
    [30000, 600],
    [70000, 800],
    [25000, 550],
    [60000, 780],
    [40000, 650]
]

y = [
    "Approved",
    "Rejected",
    "Approved",
    "Rejected",
    "Approved",
    "Rejected"
]

model = DecisionTreeClassifier(random_state=42)
model.fit(X, y)

income = int(input("Enter income: "))
credit = int(input("Enter credit score: "))

prediction = model.predict([[income, credit]])

print("Loan Prediction:", prediction[0])