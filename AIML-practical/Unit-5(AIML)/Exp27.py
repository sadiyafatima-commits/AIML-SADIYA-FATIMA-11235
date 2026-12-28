import pandas as pd
from sklearn.preprocessing import MinMaxScaler
from sklearn.preprocessing import StandardScaler

# Dataset
data = {
    "Age": [20, 25, 30, 35, 40],
    "Marks": [50, 60, 70, 80, 90]
}

df = pd.DataFrame(data)

print("Original Data:")
print(df)

# Min-Max Scaling
minmax = MinMaxScaler()

scaled_data = minmax.fit_transform(df)

print("\nMin-Max Scaling:")
print(pd.DataFrame(scaled_data, columns=df.columns))

# Standardization
standard = StandardScaler()

standard_data = standard.fit_transform(df)

print("\nStandardization:")
print(pd.DataFrame(standard_data, columns=df.columns))