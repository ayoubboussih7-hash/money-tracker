 
                                                    Documentation SQL – Money Tracker

1. Présentation de la base de données

1.1 Objectif

La base de données Money Tracker a pour objectif de gérer les finances personnelles. Elle permet d'enregistrer les revenus et les dépenses, de les organiser par catégories et de suivre les mouvements financiers.

1.2 Système de gestion de base de données

- SGBD : MySQL 8.4
- Base de données : `money_tracker`
- Langage utilisé : SQL

1.3 Organisation

La base de données contient deux tables principales :

- categories : stocke les différentes catégories de revenus et de dépenses (Alimentation, Transport, Logement, Santé, Salaire et Loisirs).
- transactions : stocke les opérations financières avec leur montant, leur type, leur description, leur date et leur catégorie.

1.4 Relation entre les tables

La relation entre `categories` et `transactions` est de type **One-to-Many (1:N)**.

Une catégorie peut être associée à plusieurs transactions, tandis qu'une transaction appartient à une seule catégorie.

Cette relation est assurée par la clé étrangère `category_id` dans la table `transactions`.

---

2. Structure des tables

2.1 Table `categories`

Cette table permet de stocker les différentes catégories financières.

| Colonne | Type de données | Contraintes |
|---|---|---|
| `id` | INT | PRIMARY KEY, AUTO_INCREMENT |
| `name` | VARCHAR(100) | NOT NULL, UNIQUE |
| `description` | TEXT | Aucune |

Explication des contraintes :

- `PRIMARY KEY` : identifie chaque catégorie de manière unique.
- `AUTO_INCREMENT` : génère automatiquement l'identifiant.
- `NOT NULL` : oblige l'utilisateur à saisir le nom de la catégorie.
- `UNIQUE` : empêche l'utilisation de deux noms de catégories identiques.

2.2 Table `transactions`

Cette table permet d'enregistrer les revenus et les dépenses.

| Colonne | Type de données | Contraintes |
|---|---|---|
| `id` | INT | PRIMARY KEY, AUTO_INCREMENT |
| `amount` | DECIMAL(10,2) | NOT NULL, CHECK (amount > 0) |
| `description` | TEXT | NOT NULL |
| `type` | VARCHAR(10) | NOT NULL, CHECK (type IN ('income', 'expense')) |
| `transaction_date` | DATE | NOT NULL |
| `category_id` | INT | NOT NULL, FOREIGN KEY |

Explication des contraintes :

- `PRIMARY KEY` : identifie chaque transaction de manière unique.
- `AUTO_INCREMENT` : génère automatiquement l'identifiant.
- `NOT NULL` : oblige à renseigner les champs concernés.
- `CHECK (amount > 0)` : garantit que le montant est supérieur à zéro.
- `CHECK (type IN ('income', 'expense'))` : accepte uniquement les valeurs `income` et `expense`.
- `FOREIGN KEY` : relie chaque transaction à une catégorie existante dans la table `categories`.

La colonne `category_id` est une clé étrangère qui référence la colonne `id` de la table `categories`.

---

3. DDL – Data Definition Language

Le DDL est un langage SQL utilisé pour créer et modifier la structure d'une base de données.

Dans ce projet, les principales commandes DDL utilisées sont :

3.1 CREATE TABLE

La commande `CREATE TABLE` permet de créer une nouvelle table dans la base de données.

Création de la table categories :

```sql
CREATE TABLE categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
);
```

Création de la table transactions :

```sql
CREATE TABLE transactions (
    id INT PRIMARY KEY AUTO_INCREMENT,
    amount DECIMAL(10,2) NOT NULL CHECK(amount > 0),
    description TEXT NOT NULL,
    type VARCHAR(10) NOT NULL CHECK (type IN ('income', 'expense')),
    transaction_date DATE NOT NULL,
    category_id INT NOT NULL,
    FOREIGN KEY (category_id) REFERENCES categories(id)
);
```

3.2 Explication

- `CREATE TABLE` : crée une nouvelle table.
- `PRIMARY KEY` : définit la clé primaire.
- `AUTO_INCREMENT` : génère automatiquement les identifiants.
- `FOREIGN KEY` : définit une relation entre deux tables.
- `CHECK` : impose une condition sur les valeurs enregistrées.

---

4. DML – Data Manipulation Language

Le DML est un langage SQL utilisé pour manipuler les données à l'intérieur des tables.

Dans ce projet, les commandes DML utilisées sont `INSERT`, `UPDATE` et `DELETE`.

4.1 INSERT

La commande `INSERT INTO` permet d'ajouter de nouvelles données dans une table.

Exemple :

```sql
INSERT INTO categories (name, description)
VALUES ('Voyage', 'Dépenses liées aux voyages');
```

Cet exemple permet d'ajouter une nouvelle catégorie dans la table `categories`.

4.2 UPDATE

La commande `UPDATE` permet de modifier les données déjà enregistrées dans une table.

Exemple :

```sql
UPDATE transactions
SET amount = 180
WHERE id = 1;
```

Cet exemple permet de modifier le montant de la transaction dont l'identifiant est 1.

La condition `WHERE` permet de sélectionner précisément la transaction à modifier.

4.3 DELETE

La commande `DELETE` permet de supprimer une ligne d'une table.

Exemple :

```sql
DELETE FROM transactions
WHERE id = 30;
```

Cet exemple permet de supprimer la transaction ayant l'identifiant 30.

Attention : la condition `WHERE` est importante pour éviter de supprimer toutes les lignes de la table.

4.4 Résumé des commandes DML

| Commande | Rôle |
|---|---|
| `INSERT` | Ajouter des données |
| `UPDATE` | Modifier des données |
| `DELETE` | Supprimer des données |

---

5. DQL – Data Query Language

Le DQL est utilisé pour consulter et récupérer les données enregistrées dans la base de données.

La principale commande utilisée est `SELECT`.

5.1 Afficher toutes les transactions

```sql
SELECT * FROM transactions;
```

Cette requête affiche toutes les transactions enregistrées dans la table.

5.2 Afficher uniquement les revenus

```sql
SELECT * FROM transactions
WHERE type = 'income';
```

Cette requête affiche uniquement les transactions de type revenu.

5.3 Afficher uniquement les dépenses

```sql
SELECT * FROM transactions
WHERE type = 'expense';
```

Cette requête affiche uniquement les transactions de type dépense.

5.4 Filtrer les transactions par montant

```sql
SELECT * FROM transactions
WHERE amount > 500;
```

Cette requête affiche les transactions dont le montant est supérieur à 500 DH.

5.5 Trier les transactions par date

```sql
SELECT * FROM transactions
ORDER BY transaction_date DESC;
```

Cette requête affiche les transactions de la plus récente à la plus ancienne.

5.6 Afficher les cinq transactions les plus élevées

```sql
SELECT * FROM transactions
ORDER BY amount DESC
LIMIT 5;
```

Cette requête affiche les cinq transactions ayant les montants les plus élevés.

5.7 Résumé des commandes

| Commande | Rôle |
|---|---|
| `SELECT` | Récupérer les données |
| `WHERE` | Filtrer les résultats |
| `ORDER BY` | Trier les résultats |
| `LIMIT` | Limiter le nombre de résultats |

---

6. Fonctions d'agrégation

Les fonctions d'agrégation permettent d'effectuer des calculs sur plusieurs lignes et de retourner un résultat.

Dans ce projet, nous utilisons les fonctions `SUM()`, `COUNT()`, `AVG()`, `MAX()` et `MIN()`.

6.1 Calculer le total des revenus

```sql
SELECT SUM(amount) AS total_income
FROM transactions
WHERE type = 'income';
```

Cette requête calcule le montant total des revenus.

6.2 Calculer le total des dépenses

```sql
SELECT SUM(amount) AS total_expenses
FROM transactions
WHERE type = 'expense';
```

Cette requête calcule le montant total des dépenses.

6.3 Calculer le nombre de transactions

```sql
SELECT COUNT(*) AS total_transactions
FROM transactions;
```

Cette requête retourne le nombre total de transactions enregistrées.

6.4 Calculer la moyenne des dépenses

```sql
SELECT AVG(amount) AS average_expense
FROM transactions
WHERE type = 'expense';
```

Cette requête calcule la moyenne des montants des dépenses.

6.5 Trouver la dépense la plus élevée

```sql
SELECT MAX(amount) AS highest_expense
FROM transactions
WHERE type = 'expense';
```

Cette requête retourne le montant de la dépense la plus élevée.

6.6 Trouver la dépense la plus faible

```sql
SELECT MIN(amount) AS lowest_expense
FROM transactions
WHERE type = 'expense';
```

Cette requête retourne le montant de la dépense la plus faible.

6.7 Calculer le solde

```sql
SELECT
    SUM(CASE WHEN type = 'income' THEN amount ELSE 0 END)
    -
    SUM(CASE WHEN type = 'expense' THEN amount ELSE 0 END)
    AS balance
FROM transactions;
```

Cette requête calcule le solde en soustrayant le total des dépenses du total des revenus.

6.8 Résumé des fonctions

| Fonction | Rôle |
|---|---|
| `SUM()` | Calculer une somme |
| `COUNT()` | Compter les lignes |
| `AVG()` | Calculer une moyenne |
| `MAX()` | Trouver la valeur maximale |
| `MIN()` | Trouver la valeur minimale |


---

 7. Requêtes SQL avancées

Les requêtes avancées permettent de récupérer et d'analyser les données provenant de plusieurs tables.

7.1 Utiliser INNER JOIN

La commande `INNER JOIN` permet de combiner les données de deux tables à partir d'une relation commune.

```sql
SELECT
    transactions.id,
    transactions.amount,
    transactions.description,
    categories.name AS category
FROM transactions
INNER JOIN categories
ON transactions.category_id = categories.id;
```

Cette requête affiche les transactions avec le nom de leur catégorie.

7.2 Regrouper les transactions par catégorie

La commande `GROUP BY` permet de regrouper les lignes qui possèdent une valeur commune.

```sql
SELECT
    categories.name,
    COUNT(transactions.id) AS total_transactions
FROM categories
LEFT JOIN transactions
ON categories.id = transactions.category_id
GROUP BY categories.id, categories.name;
```

Cette requête affiche chaque catégorie avec le nombre de transactions associées.

7.3 Calculer les dépenses par catégorie

```sql
SELECT
    categories.name,
    SUM(transactions.amount) AS total_expenses
FROM transactions
INNER JOIN categories
ON transactions.category_id = categories.id
WHERE transactions.type = 'expense'
GROUP BY categories.id, categories.name;
```

Cette requête calcule le total des dépenses pour chaque catégorie.

7.4 Afficher les catégories sans transactions

```sql
SELECT categories.name
FROM categories
LEFT JOIN transactions
ON categories.id = transactions.category_id
WHERE transactions.id IS NULL;
```

Cette requête affiche les catégories qui ne possèdent aucune transaction.

7.5 Résumé des commandes avancées

| Commande | Rôle |
|---|---|
| `INNER JOIN` | Combiner les lignes correspondantes de deux tables |
| `LEFT JOIN` | Afficher toutes les lignes de la table de gauche |
| `GROUP BY` | Regrouper les données selon une colonne |
| `IS NULL` | Vérifier si une valeur est NULL |

---

8. Analyse des données par période

Cette partie permet d'analyser les revenus et les dépenses selon les périodes.

8.1 Calculer les dépenses mensuelles

```sql
SELECT
    YEAR(transaction_date) AS year,
    MONTH(transaction_date) AS month,
    SUM(amount) AS total_expenses
FROM transactions
WHERE type = 'expense'
GROUP BY YEAR(transaction_date), MONTH(transaction_date)
ORDER BY year, month;
```

Cette requête calcule le total des dépenses pour chaque mois.

8.2 Calculer les revenus mensuels

```sql
SELECT
    YEAR(transaction_date) AS year,
    MONTH(transaction_date) AS month,
    SUM(amount) AS total_income
FROM transactions
WHERE type = 'income'
GROUP BY YEAR(transaction_date), MONTH(transaction_date)
ORDER BY year, month;
```

Cette requête calcule le total des revenus pour chaque mois.

8.3 Afficher les transactions d'une période

```sql
SELECT *
FROM transactions
WHERE transaction_date BETWEEN '2026-12-01' AND '2026-12-31';
```

Cette requête affiche les transactions enregistrées entre deux dates.

8.4 Identifier le mois avec le plus de dépenses

```sql
SELECT
    YEAR(transaction_date) AS year,
    MONTH(transaction_date) AS month,
    SUM(amount) AS total_expenses
FROM transactions
WHERE type = 'expense'
GROUP BY YEAR(transaction_date), MONTH(transaction_date)
ORDER BY total_expenses DESC
LIMIT 1;
```

Cette requête identifie le mois qui possède le montant total de dépenses le plus élevé.