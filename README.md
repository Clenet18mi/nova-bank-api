# Nova-Bank API

API bancaire robuste développée avec Spring Boot 3.

## 🚀 Démarrage Rapide (Docker)

```bash
# Démarrer tous les services
docker-compose up -d

# Les migrations Flyway s'exécutent automatiquement

# Accéder à l'API
# http://localhost:8080
# Documentation Swagger: http://localhost:8080/swagger-ui.html
```

## 📋 Prérequis

- Docker & Docker Compose

## 🔧 Commandes Utiles

```bash
# Voir les logs
docker-compose logs -f app

# Arrêter les services
docker-compose down

# Redémarrer
docker-compose restart

# Reconstruire l'image
docker-compose build --no-cache
docker-compose up -d
```

## 📦 Technologies

- Spring Boot 3
- PostgreSQL 15
- JWT
- Swagger/OpenAPI
- Flyway (migrations)

## 🌐 Ports

- API : http://localhost:8080
- Swagger : http://localhost:8080/swagger-ui.html
- PostgreSQL : localhost:5432
