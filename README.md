# GlamBeauty - Mini E-commerce

Application web de vente de produits cosmétiques développée avec Spring Boot et Thymeleaf.

---

## Technologies utilisées

- **Java 17**
- **Spring Boot 4.0.6**
- **Spring Data JPA / Hibernate**
- **Thymeleaf** (moteur de templates)
- **MySQL**
- **Lombok**
- **Maven**

---

## Architecture

Le projet suit le pattern **MVC (Model - View - Controller)** :

```
src/
├── main/
│   ├── java/com/example/miniecommerce/
│   │   ├── controllers/      # Couche présentation (HTTP)
│   │   ├── entities/         # Modèles JPA (tables BDD)
│   │   ├── enums/            # Types énumérés
│   │   ├── repositories/     # Accès aux données (JpaRepository)
│   │   └── services/         # Logique métier
│   │       └── impl/
│   └── resources/
│       ├── templates/        # Vues Thymeleaf (HTML)
│       ├── static/           # CSS, images
│       ├── application.properties
│       └── data.sql          # Données initiales
```

---

## Prérequis

- Java 17+
- Maven
- MySQL (démarré sur le port 3306)

---

## Installation & Lancement

**1. Cloner le projet**
```bash
git clone <url-du-repo>
cd MiniEcommerce
```

**2. Configurer la base de données**

Dans `src/main/resources/application.properties`, vérifier :
```properties
spring.datasource.url=jdbc:mysql://localhost:3306/miniecommerce_db?createDatabaseIfNotExist=true
spring.datasource.username=root
spring.datasource.password=
```

La base de données est créée automatiquement au premier démarrage.

**3. Lancer l'application**
```bash
mvn spring-boot:run
```

**4. Accéder à l'application**

Ouvrir le navigateur sur : [http://localhost:8080](http://localhost:8080)

---

## Fonctionnalités

- Catalogue de produits par catégorie (Skincare, Makeup, Haircare)
- Ajout au panier et gestion des quantités
- Processus de commande complet (checkout)
- Choix de la méthode de paiement (Carte, PayPal, Virement, Cash)
- Page de confirmation de commande
- Gestion du stock automatique à la commande
- Inscription et connexion utilisateur

---

## Pages principales

| URL | Description |
|-----|-------------|
| `/` | Page d'accueil avec produits vedettes |
| `/produits` | Catalogue complet |
| `/panier` | Panier de l'utilisateur |
| `/checkout` | Formulaire de commande |
| `/confirmation/{id}` | Confirmation après commande |
| `/inscription` | Création de compte |
| `/connexion` | Connexion |

---

## Entités principales

- **Utilisateurs** : compte client
- **Produits** : articles disponibles avec stock
- **Categories** : regroupement des produits
- **Paniers / LignePaniers** : panier en cours
- **Commandes / LigneCommandes** : commandes passées
