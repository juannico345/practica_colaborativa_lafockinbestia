import pandas as pd
import matplotlib.pyplot as plt
import numpy as np

df = pd.read_csv('datos.csv')

df['color_G_W1'] = df['phot_g_mean_mag'] - df['w1mag']

plt.figure(figsize=(10, 8))
hb = plt.hexbin(df['color_G_W1'], df['phot_g_mean_mag'], gridsize=50, cmap='magma', bins='log')

cb = plt.colorbar(hb, label='log10(N objetos)')
plt.gca().invert_yaxis() 
plt.xlabel('Color G - W1')
plt.ylabel('Magnitud G')
plt.title('Mapa de Densidad')

plt.savefig('resultado_magallanes.png')
print("Análisis completado. Imagen resultado_magallanes.png generada.")
