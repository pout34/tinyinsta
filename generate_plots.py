import pandas as pd
import matplotlib.pyplot as plt

# conc.png
conc = pd.read_csv('out/conc.csv')
conc_grouped = conc.groupby('PARAM')['AVG_TIME'].agg(['mean', 'std']).reset_index()

fig, ax = plt.subplots(figsize=(10, 6))
ax.bar(conc_grouped['PARAM'].astype(str), conc_grouped['mean'],
       yerr=conc_grouped['std'], capsize=5, color='steelblue', edgecolor='black')
ax.set_xlabel('Nombre d\'utilisateurs simultanés')
ax.set_ylabel('Temps moyen de réponse (ms)')
ax.set_title('TinyInsta - Passage à l\'échelle sur la charge')
plt.tight_layout()
plt.savefig('out/conc.png')
print("conc.png généré !")

# fanout.png
fanout = pd.read_csv('out/fanout.csv')
fanout_grouped = fanout.groupby('PARAM')['AVG_TIME'].agg(['mean', 'std']).reset_index()

fig, ax = plt.subplots(figsize=(10, 6))
ax.bar(fanout_grouped['PARAM'].astype(str), fanout_grouped['mean'],
       yerr=fanout_grouped['std'], capsize=5, color='coral', edgecolor='black')
ax.set_xlabel('Nombre de followers')
ax.set_ylabel('Temps moyen de réponse (ms)')
ax.set_title('TinyInsta - Passage à l\'échelle sur le fanout')
plt.tight_layout()
plt.savefig('out/fanout.png')
print("fanout.png généré !")
