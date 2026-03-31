# Projet Étudiants - API Spring Boot + Application Flutter

Ce projet est un mini-projet complet composé d'une API REST développée avec Spring Boot, d'une base de données PostgreSQL (via Docker), et d'une application mobile Flutter qui consomme l'API.

## Structure du projet

## Prérequis

- **Docker** et **Docker Compose** installés sur votre machine  
  ([https://docs.docker.com/get-docker/](https://docs.docker.com/get-docker/))
- **Flutter SDK** installé et configuré  
  ([https://docs.flutter.dev/get-started/install](https://docs.flutter.dev/get-started/install))
- Un navigateur web (Chrome, Edge, etc.) pour exécuter l'application Flutter en mode web

## Lancer l'API Spring Boot avec Docker Compose

1. Ouvrez un terminal et placez-vous à la racine du projet (`projet-etudiants/`).
2. Construisez et démarrez les conteneurs avec la commande suivante :

   ```bash
   docker compose up --build

Cette commande va :

Démarrer un conteneur PostgreSQL avec la base de données.

Construire l'image de l'API Spring Boot et la démarrer.

Exposer l'API sur le port 8080 de votre machine hôte.

Une fois les conteneurs démarrés, l'API est accessible à l'adresse :
http://localhost:8080/api/etudiants

Vous pouvez tester avec curl ou un navigateur :

bash
curl http://localhost:8080/api/etudiants
Vous devriez recevoir un JSON contenant une liste d'étudiants (les données initiales sont chargées automatiquement via CommandLineRunner).

Pour arrêter les conteneurs :

bash
docker compose down
Lancer l'application Flutter
L'application Flutter est conçue pour consommer l'API REST exposée sur http://localhost:8080.

Assurez-vous que les conteneurs Docker sont démarrés (voir section précédente).

Ouvrez un nouveau terminal et placez-vous dans le dossier mobile-app/ :

bash
cd mobile-app
Récupérez les dépendances Flutter :

bash
flutter pub get
Lancez l'application sur le navigateur Chrome :

bash
flutter run -d chrome
L'application s'ouvrira dans votre navigateur et affichera la liste des étudiants récupérée depuis l'API.

Note : Si vous rencontrez des erreurs CORS ou de connexion, vérifiez que l'API tourne bien sur localhost:8080 et que le serveur est accessible. Pour le développement, vous pouvez aussi désactiver temporairement la sécurité CORS de Chrome avec :

bash
chrome.exe --user-data-dir="C:/temp/chrome_dev" --disable-web-security
API Endpoints
Méthode	URL	Description
GET	/api/etudiants	Retourne la liste des étudiants
Fonctionnalités de l'application Flutter
Affichage de la liste des étudiants (CIN, Nom, Date de naissance) dans un ListView.builder.

Utilisation du package http pour les appels API.

Modèle Etudiant avec sérialisation/désérialisation JSON.

Remarques supplémentaires
Les données initiales de la base de données sont insérées automatiquement au démarrage de l'API via un CommandLineRunner (au moins 5 étudiants sont préchargés).

L'API utilise Spring Data JPA et PostgreSQL.

Tous les services communiquent via un réseau Docker dédié.

Le fichier docker-compose.yml assure que l'API démarre après la base de données grâce à la directive depends_on.

Développement et débogage
Pour modifier le code de l'API, arrêtez les conteneurs, effectuez vos modifications, puis relancez docker compose up --build.

Pour le frontend Flutter, les modifications sont automatiquement rechargées à chaud (hot reload) pendant l'exécution avec flutter run.

Liens utiles
Documentation Spring Boot

Documentation Flutter

Docker Compose