# Confidence-based reasoning

rules = {
    "fever": 0.8,
    "cough": 0.7,
    "fatigue": 0.6
}

print("Enter symptom confidence (0 to 1)")

symptoms = ["fever", "cough", "fatigue"]
total = 0

for symptom in symptoms:
    value = float(input(symptom + ": "))
    total += value * rules[symptom]

confidence = total / len(symptoms) * 100

print("Confidence Score:", round(confidence, 2), "%")

if confidence >= 70:
    print("High confidence")
elif confidence >= 40:
    print("Medium confidence")
else:
    print("Low confidence")