from sklearn.naive_bayes import GaussianNB

# Small dataset
X = [
    [20, 80],
    [25, 75],
    [30, 70],
    [60, 30],
    [65, 25],
    [70, 20]
]

y = [
    "Pass",
    "Pass",
    "Pass",
    "Fail",
    "Fail",
    "Fail"
]

model = GaussianNB()
model.fit(X, y)

# Predict a new student's result
new_student = [[28, 72]]

prediction = model.predict(new_student)

print("Predicted Result:", prediction[0])