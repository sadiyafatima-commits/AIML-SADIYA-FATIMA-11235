import matplotlib.pyplot as plt

# Dataset
subjects = ["Python", "Java", "AI", "Math"]
marks = [80, 75, 90, 65]

# Bar Chart
plt.bar(subjects, marks)
plt.title("Subject Marks")
plt.xlabel("Subjects")
plt.ylabel("Marks")
plt.show()

# Pie Chart
plt.pie(
    marks,
    labels=subjects,
    autopct="%1.1f%%"
)
plt.title("Marks Distribution")
plt.show()

# Histogram
plt.hist(marks, bins=5)
plt.title("Marks Histogram")
plt.xlabel("Marks")
plt.ylabel("Frequency")
plt.show()
