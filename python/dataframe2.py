# ==============================
# Ejemplo: Importar dataset, describirlo y graficar
# ==============================

import pandas as pd
import matplotlib.pyplot as plt

# 1️ Importar el dataset (archivo CSV)
# Si tu archivo está en la misma carpeta, basta con su nombre
# Ejemplo: data = pd.read_csv("ventas.csv")
data = pd.read_csv("ventas.csv")

# 2️ Mostrar las primeras filas
print("Primeras filas del dataset:")
print(data.head())

# 3️ Generar estadísticas descriptivas de variables numéricas
print("\nDescripción estadística (describe):")
print(data.describe())

# Si el dataset tiene variables categóricas, puedes incluirlas también:
print("\nDescripción completa (numéricas y categóricas):")
print(data.describe(include='all'))

# 4️ Gráfico simple — por ejemplo, columna 'ventas' vs 'fecha'
plt.figure(figsize=(8,4))
plt.plot(data["fecha"], data["ventas"], marker="o")
plt.title("Ventas diarias")
plt.xlabel("Fecha")
plt.ylabel("Valor de ventas")
plt.grid(True)
plt.tight_layout()
plt.show()
