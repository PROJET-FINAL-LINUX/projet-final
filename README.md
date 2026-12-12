# Projet Final Linux — Site web avec Docker

## 1. Présentation du projet

Ce projet consiste à déployer un site web avec Docker et Apache.

Le site est construit à partir d'une image Docker basée sur PHP 8.4 avec Apache. Il contient plusieurs pages HTML et une feuille de style CSS.

## 2. Prérequis

Pour utiliser ce projet, il faut disposer de :

- Linux ou d'un environnement compatible.
- Git.
- Docker.

## 3. Structure du projet

```text
projet-final/
├── site/
│   ├── index.html
│   ├── contact.html
│   ├── tours.html
│   └── style.css
├── scripts/
│   ├── deploy.sh
│   └── stats.sh
├── Dockerfile
├── .dockerignore
└── README.md
```

## 4. Construction de l'image Docker

Depuis le dossier du projet, exécuter :

```bash
docker build -t projet-final .
```

Cette commande construit une image Docker nommée `projet-final`.

## 5. Lancement du conteneur

Pour démarrer le site :

```bash
docker run -d --name site -p 8081:80 projet-final
```

Le site est ensuite accessible dans un navigateur à l'adresse :

http://localhost:8081

Pour vérifier que le conteneur fonctionne :

```bash
docker ps
```

## 6. Déploiement automatique

Le script `scripts/deploy.sh` permet d'automatiser le déploiement du site.

Il permet notamment de récupérer les dernières modifications, reconstruire l'image Docker, remplacer le conteneur existant et vérifier que le site répond correctement.

Pour l'exécuter :

```bash
./scripts/deploy.sh
```

## 7. Statistiques du conteneur

Le script `scripts/stats.sh` analyse les journaux du conteneur Docker `site`.

Il affiche notamment :

- Le nombre de requêtes.
- Le nombre d'erreurs 404.
- L'adresse IP la plus active.
- La page la plus demandée.

Pour l'exécuter :

```bash
./scripts/stats.sh
```

## 8. Intégration continue avec GitHub Actions

Le workflow GitHub Actions situé dans `.github/workflows/docker.yml` automatise la vérification de la construction de l'image Docker.

Il se déclenche lors d'un push sur la branche de test configurée ou lors d'une Pull Request.

Le workflow vérifie que l'image Docker peut être construite correctement.

## 9. Arrêter le conteneur

Pour arrêter le site :

```bash
docker stop site
```

Pour supprimer le conteneur :

```bash
docker rm site
```

---

Projet réalisé dans le cadre du projet final Linux.
