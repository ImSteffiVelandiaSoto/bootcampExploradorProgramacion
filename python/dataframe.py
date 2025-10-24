import pandas as pd
import matplotlib.pyplot as plt

# 1 Cargar el dataset directamente desde GitHub (Palmer Penguins)
url = "https://raw.githubusercontent.com/allisonhorst/palmerpenguins/main/inst/extdata/penguins.csv"
penguins = pd.read_csv(url)


# 2️ Ver las primeras filas
print("Primeras filas del dataset Penguins:")
print(penguins.head())

# 3️ Ver información general del dataset
print("\nInformación general del dataset:")
print(penguins.info())

# 4️ Generar estadísticas descriptivas (numéricas)
print("\nDescripción estadística (describe numéricas):")
print(penguins.describe())

# 5️ Descripción incluyendo variables categóricas
print("\nDescripción general (numéricas y categóricas):")
print(penguins.describe(include='all'))

# 6️ Gráfico simple — relación entre masa corporal y longitud del pico
plt.figure(figsize=(8, 5))
plt.scatter(penguins["bill_length_mm"],penguins["body_mass_g"], c="teal",alpha=0.6, edgecolors="black")
plt.title("Relación entre longitud del pico y masa corporal (Penguins)")
plt.xlabel("Longitud del pico (mm)")
plt.ylabel("Masa corporal (g)")
plt.grid(True)
plt.tight_layout()
plt.show()



plt.figure(figsize=(8, 5))
plt.scatter(penguins["bill_length_mm"],penguins["body_mass_g"], c="teal",alpha=0.6, edgecolors="black")
plt.title("Relación entre longitud del pico y masa corporal (Penguins)22222")
plt.xlabel("Longitud del pico (mm)")
plt.ylabel("Masa corporal (g)")
plt.grid(True)
plt.tight_layout()
plt.show()