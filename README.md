# Restaurant Microservices Project

Ce projet contient trois microservices Java Spring Boot pour la gestion d'un restaurant, avec communication synchrone et asynchrone.
Le dossier `tools` inclut une distribution Apache Maven locale pour exécuter le build sans installation système de Maven.

## Microservices

- `restaurant-service` : gestion des restaurants et des menus (port 8081).
- `order-service` : création des commandes, communication synchrone avec `restaurant-service`, publication d'événements RabbitMQ (port 8082).
- `delivery-service` : traitement asynchrone des commandes via RabbitMQ, consultation synchrone de `order-service` (port 8083).

## Architecture

- Communication synchrone : `order-service` appelle `restaurant-service` pour vérifier les menus.
- Communication asynchrone : `order-service` publie un événement `order.created` sur RabbitMQ.
- `delivery-service` consomme l'événement afin de créer une livraison.

## CI/CD

Chaque microservice a un pipeline GitHub Actions qui construit l'image Docker et la pousse vers DockerHub.
Les workflows sont dans `.github/workflows/`.

Ce projet fournit également un pipeline GitLab CI dans `.gitlab-ci.yml`.

Pour configurer GitHub :
1. Créez un repository GitHub pour ce projet.
2. Ajoutez les secrets dans les paramètres du repository :
   - `DOCKERHUB_USERNAME` : votre nom d'utilisateur DockerHub
   - `DOCKERHUB_TOKEN` : votre token d'accès DockerHub
3. Poussez le code sur la branche `main` pour déclencher les builds.

Pour configurer GitLab :
1. Créez un projet GitLab.
2. Dans `Settings > CI / CD > Variables`, ajoutez :
   - `DOCKERHUB_USERNAME`
   - `DOCKERHUB_TOKEN`
3. Poussez le projet sur GitLab. Le pipeline `.gitlab-ci.yml` s'exécutera automatiquement.

## Déploiement

### Développement (avec build local)

```bash
docker compose up --build
```

### Production (avec images DockerHub)

Utilisez les fichiers `docker-compose.*.yml` pour déployer des services individuels ou le `docker-compose.yml` pour tous.

```bash
# Tous les services
docker compose up

# Service individuel
docker compose -f docker-compose.restaurant-service.yml up
```

## Commandes utiles

### Construction du projet

```bash
mvn clean package
```

### Construction avec le Maven local inclus

```bash
tools/apache-maven-3.9.9/bin/mvn clean package
```

### Arrêter les services

```bash
docker compose down
```

### Scripts fournis

- `run-services.ps1` : démarre les services Docker
- `test-services.ps1` : teste les endpoints REST et la chaîne de traitement
- `stop-services.ps1` : arrête les services Docker

## Endpoints API

### Restaurant Service
- `GET /api/restaurants` : liste des restaurants
- `GET /api/restaurants/{id}` : détails d'un restaurant
- `GET /api/restaurants/{id}/menu` : menu d'un restaurant

### Order Service
- `GET /api/orders` : liste des commandes
- `GET /api/orders/{id}` : détails d'une commande
- `POST /api/orders` : créer une commande

### Delivery Service
- `GET /api/deliveries` : liste des livraisons
- `GET /api/deliveries/{id}/order` : commande associée à une livraison

## Auteur

- GitHub : `kalla diele nivernand clavel`
- Email : `mouhamedclavel@gmail.com`


### Accès

- Restaurant : http://localhost:8081/api/restaurants
- Order : http://localhost:8082/api/orders
- Delivery : http://localhost:8083/api/deliveries
- RabbitMQ management : http://localhost:15672 (guest/guest)

## CI/CD

Chaque microservice possède un pipeline GitHub Actions dans `.github/workflows/`.
Les images Docker sont poussées vers Docker Hub avec les secrets :

- `DOCKER_HUB_USERNAME`
- `DOCKER_HUB_ACCESS_TOKEN`

Remplacez ces secrets dans votre dépôt GitHub pour activer le push d’images Docker.
