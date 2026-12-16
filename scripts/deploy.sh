
#!/bin/bash

# Arrêter le script en cas d'erreur non gérée
set -e

# Se placer automatiquement à la racine du dépôt
cd "$(dirname "$0")/.." || { echo "Échec : impossible d'accéder au dépôt"; exit 1; }

# Récupérer les dernières modifications depuis GitHub
if ! git pull origin main; then
    echo "Échec : impossible de récupérer les modifications"
    exit 1
fi

# Construire l'image Docker du projet
if ! docker build -t projet-final .; then
    echo "Échec : construction de l'image impossible"
    exit 1
fi

# Supprimer l'ancien conteneur s'il existe
docker rm -f site 2>/dev/null || true

# Démarrer le nouveau conteneur sur le port 8081
if ! docker run -d --name site -p 8081:80 projet-final; then
    echo "Échec : impossible de démarrer le conteneur"
    exit 1
fi

# Vérifier que le site répond correctement avec curl
for tentative in {1..10}; do
    if curl -fsS http://localhost:8081/ >/dev/null; then
        echo "Déploiement réussi"
        exit 0
    fi
    sleep 1
done

# Afficher un message si le site ne répond pas
echo "Échec : le site ne répond pas après plusieurs tentatives"
exit 1

