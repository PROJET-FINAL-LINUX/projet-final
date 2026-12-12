
#!/bin/bash

# Choisir le nom du conteneur (site par défaut)
CONTENEUR=${1:-site}

# Vérifier que le conteneur existe
if ! docker container inspect "$CONTENEUR" >/dev/null 2>&1; then
    echo "Erreur : le conteneur $CONTENEUR n'existe pas"
    exit 1
fi

# Récupérer les logs du conteneur
LOGS=$(docker logs "$CONTENEUR" 2>/dev/null)

# Vérifier que les logs ne sont pas vides
if [ -z "$LOGS" ]; then
    echo "Erreur : aucune visite enregistrée"
    exit 1
fi

# Compter le nombre de requêtes HTTP
REQUETES=$(echo "$LOGS" | grep -c '"')

# Vérifier qu'il existe des requêtes
if [ "$REQUETES" -eq 0 ]; then
    echo "Erreur : aucune visite enregistrée"
    exit 1
fi

# Compter les erreurs 404
ERREURS=$(echo "$LOGS" | grep '" 404 ' | wc -l)

# Trouver l'adresse IP la plus active
IP=$(echo "$LOGS" | grep '"' | cut -d' ' -f1 | sort | uniq -c | sort -rn | head -n 1 | awk '{print $2}')

# Trouver la page la plus demandée
PAGE=$(echo "$LOGS" | grep '"' | cut -d'"' -f2 | cut -d' ' -f2 | sort | uniq -c | sort -rn | head -n 1 | awk '{print $2}')

# Afficher les statistiques
echo "Requêtes : $REQUETES"
echo "Erreurs 404 : $ERREURS"
echo "IP la plus active : $IP"
echo "Page la plus demandée : $PAGE"
