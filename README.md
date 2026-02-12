# 📦 Système d'Archives Client-Serveur

Un système d'archives distribué en architecture client-serveur développé.

## 🎯 Fonctionnalités

- **LIST** : Liste les archives disponibles sur le serveur
- **CREATE** : Crée et envoie une archive au format `.arch` personnalisé
- **EXTRACT** : Télécharge et extrait une archive
- **BROWSE** : Navigation interactive dans une archive sans extraction physique

## 🚀 Installation rapide

### Serveur
```bash
git clone https://github.com/VotreUsername/LO14-Systeme-Archives.git
cd LO14-Systeme-Archives
./serveur.sh
```

### Client
```bash
# Installer le client portable
scp user@serveur:~/LO14-Systeme-Archives/vsh_portable.sh ~/vsh
sudo mv ~/vsh /usr/local/bin/vsh
sudo chmod +x /usr/local/bin/vsh
```

## 📖 Utilisation
```bash
# Lister les archives
vsh -list serveur 8080

# Créer une archive
cd /mon/projet
vsh -create serveur 8080 mon_projet

# Extraire une archive
vsh -extract serveur 8080 mon_projet

# Naviguer dans une archive
vsh -browse serveur 8080 mon_projet
```

## 🏗️ Architecture
```
┌─────────────┐         TCP          ┌──────────────┐
│   Client    │ ◄──────────────────► │   Serveur    │
│   (vsh)     │      Port 8080       │   (socat)    │
└─────────────┘                      └──────┬───────┘
                                            │
                                    ┌───────┴────────┐
                                    │    Modules     │
                                    ├────────────────┤
                                    │ • list.sh      │
                                    │ • create.sh    │
                                    │ • extract.sh   │
                                    │ • browse.sh    │
                                    └────────────────┘
```

## 🛠️ Technologies

- **Bash** : Programmation système
- **socat** : Serveur TCP avec gestion concurrente (fork)
- **netcat** : Client TCP
- **sed, awk, find** : Parsing et traitement de données

## 📁 Structure du projet
```
LO14-Systeme-Archives/
├── serveur.sh              # Point d'entrée serveur
├── vsh.sh                  # Client (avec dépendances)
├── vsh_portable.sh         # Client autonome (recommandé)
├── scripts/
│   ├── handle_client.sh    # Routeur de commandes
│   ├── generate_archive.sh # Générateur format .arch
│   └── modules/            # Modules serveur
│       ├── list.sh         # Liste les archives
│       ├── create.sh       # Sauvegarde une archive
│       ├── extract.sh      # Envoie une archive
│       └── browse.sh       # Navigation (usage SSH)
├── archives/               # Stockage des archives
└── logs/                   # Logs du serveur
```

## 🎓 Format d'archive .arch

Le projet utilise un format personnalisé structuré en deux parties :
```
3:21                           ← Indices (header_start:body_start)

directory /chemin/projet       ← HEADER (métadonnées)
fichier.txt -rw-r--r-- 50 1 2
@

Contenu du fichier             ← BODY (contenus)
```

## ⚡ Performances

Grâce à l'utilisation de `fork`, le serveur peut gérer plusieurs clients simultanément :
- **Sans fork** : ~20 secondes pour 10 clients (séquentiel)
- **Avec fork** : ~2 secondes pour 10 clients (parallèle)
- **Gain** : 90% de performance

## 🤝 Contributions

Les contributions sont les bienvenues ! N'hésitez pas à :
- 🐛 Signaler des bugs
- 💡 Proposer des améliorations
- 🔀 Soumettre des pull requests

