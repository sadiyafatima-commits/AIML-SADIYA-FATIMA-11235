# Weather prediction

weather = [
    ("Sunny", "Hot"),
    ("Sunny", "Hot"),
    ("Cloudy", "Mild"),
    ("Rainy", "Cool"),
    ("Rainy", "Cool"),
    ("Cloudy", "Mild"),
    ("Sunny", "Hot"),
    ("Rainy", "Cool")
]

print("Weather Prediction System")

sunny = 0
rainy = 0
cloudy = 0

for condition, temperature in weather:
    if condition == "Sunny":
        sunny += 1
    elif condition == "Rainy":
        rainy += 1
    else:
        cloudy += 1

total = len(weather)

print("Sunny Probability:", sunny / total)
print("Rainy Probability:", rainy / total)
print("Cloudy Probability:", cloudy / total)

print("Most common weather:")

counts = {
    "Sunny": sunny,
    "Rainy": rainy,
    "Cloudy": cloudy
}

print(max(counts, key=counts.get))