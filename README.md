##                                                    Money Tracker

Présentation

Money Tracker est un projet de gestion des finances personnelles. Il permet d'organiser les revenus et les dépenses afin de mieux suivre les opérations financières et comprendre l'utilisation de son argent.

Le projet met l'accent sur la conception et la manipulation d'une base de données relationnelle avec MySQL.

## Objectifs

- Concevoir une base de données fiable.
- Organiser les transactions par catégories.
- Enregistrer les revenus et les dépenses.
- Effectuer des opérations CRUD.
- Rechercher et filtrer les transactions.
- Calculer des statistiques financières.

## Fonctionnalités

- Gestion des catégories.
- Gestion des transactions.
- Filtrage par type de transaction.
- Recherche et filtrage par date.
- Tri des transactions.
- Calcul du total des revenus et des dépenses.
- Calcul du solde et des statistiques financières.

## Technologies utilisées

- MySQL 8.4 : gestion de la base de données.
- SQL : création, modification et interrogation des données.
- PHP 8.3 : préparation du développement Backend.
- Docker : environnement de développement.
- Apache : serveur web.

## Structure du projet

```text
money-tracker/
│
├── database/
│   └── database.sql
│
├── docs/
│   ├── SQL_DDL_DML.md
│   └── UML_Use_Case.md
│
├── .gitignore
├── README.md
├── Dockerfile
└── index.php
```

## Base de données

La base de données s'appelle `money_tracker`.

Elle contient principalement deux tables :

- categories : stocke les catégories des transactions.
- transactions : stocke les revenus et les dépenses.

Les relations entre les tables sont assurées par des clés primaires (PRIMARY KEY) et étrangères (FOREIGN KEY).

## Installation

### 1. Cloner le projet

```bash
git clone https://github.com/ayoubboussih7-hash/money-tracker.git
```

### 2. Accéder au projet

```bash
cd money-tracker
```

### 3. Créer la base de données

Exécuter le fichier suivant dans MySQL :

```text
database/database.sql
```

### 4. Consulter la documentation

Les documents détaillés sont disponibles dans le dossier `docs/`.

## Documentation

- [SQL DDL & DML](docs/SQL_DDL_DML.md)
- [UML Use Case](docs/UML_Use_Case.md)

## Auteur

Projet réalisé dans le cadre de la formation YouCode.