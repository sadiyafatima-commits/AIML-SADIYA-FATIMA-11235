from sklearn.naive_bayes import GaussianNB

# Attendance and internal marks
X = [
    [90, 85],
    [85, 80],
    [80, 75],
    [40, 35],
    [45, 30],
    [50, 40],
    [95, 90],
    [70, 65]
]

# Student results
y = [
    "Pass",
    "Pass",
    "Pass",
    "Fail",
    "Fail",
    "Fail",
    "Pass",
    "Pass"
]

model = GaussianNB()
model.fit(X, y)

attendance = float(input("Enter attendance: "))
marks = float(input("Enter internal marks: "))

prediction = model.predict([[attendance, marks]])

print("Student Performance:", prediction[0])