# Educational rule-based example
# This is not a medical diagnosis.

print("Viral Infection Prediction")

fever = input("Fever (yes/no): ").lower()
cough = input("Cough (yes/no): ").lower()
fatigue = input("Fatigue (yes/no): ").lower()
covid_test = input(
    "COVID test (positive/negative/pending): "
).lower()

blood_report = input(
    "Blood report (normal/abnormal/pending): "
).lower()

score = 0

if fever == "yes":
    score += 1

if cough == "yes":
    score += 1

if fatigue == "yes":
    score += 1

if covid_test == "positive":
    score += 2

if blood_report == "abnormal":
    score += 1

print("\nRule-based result:")

if score >= 4:
    print("High symptom score")
elif score >= 2:
    print("Moderate symptom score")
else:
    print("Low symptom score")

if covid_test == "pending":
    print("COVID test result is pending.")

if blood_report == "pending":
    print("Blood report is pending.")

print("This program cannot confirm an infection.")