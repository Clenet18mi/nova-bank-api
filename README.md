# Nova-Bank API

API bancaire robuste développée avec Spring Boot 3 et architecture micro-services.

## 🚀 Features

- ✅ Architecture micro-services avec service discovery
- ✅ Sécurité JWT avec refresh tokens
- ✅ Base de données PostgreSQL avec migrations Flyway
- ✅ Documentation Swagger/OpenAPI complète
- ✅ Gestion des comptes bancaires avec validation
- ✅ Transactions sécurisées avec vérification de solde
- ✅ Historique des transactions
- ✅ Rate limiting et protection CSRF
- ✅ Tests unitaires et d'intégration

## 📋 Prérequis

- Java 17+
- Maven 3.8+
- PostgreSQL 14+
- Docker (optionnel)

## 🔧 Installation

```bash
mvn clean install
docker-compose up -d
```

## 🏃 Démarrage

```bash
mvn spring-boot:run
```

API disponible sur `http://localhost:8080`
Swagger UI : `http://localhost:8080/swagger-ui.html`

## 📦 Technologies

- Spring Boot 3
- Spring Security
- PostgreSQL
- JWT
- Swagger/OpenAPI
- Flyway (migrations)
- Docker
