
USE money_tracker ;

CREATE TABLE categories (
    id INT PRIMARY KEY AUTO_INCREMENT ,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT 
);

CREATE TABLE transactions(
    id INT PRIMARY KEY AUTO_INCREMENT ,
    amount DECIMAL(10,2) NOT NULL CHECK(amount > 0),
    description TEXT NOT NULL,
    type VARCHAR(10) NOT NULL CHECK (Type IN ('income', 'expense')),
    transaction_date DATE NOT NULL ,
    category_id INT NOT NULL ,
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE RESTRICT
);


INSERT INTO categories (name, description)
VALUES
('Transport', 'Dépenses liées aux déplacements et au transport'),
('Logement', 'Dépenses liées au loyer et aux charges du logement'),
('Santé', 'Dépenses liées aux soins médicaux et aux médicaments'),
('Salaire', 'Revenus provenant du travail'),
('Loisirs', 'Dépenses liées aux activités de divertissement'),
('Alimentation', 'Dépenses liées à la nourriture');


INSERT INTO transactions (amount , type , description , transaction_date , category_id)
VALUES
(150.00, 'expense', 'Achat des courses', '2026-12-15', 1),
(50.00 , 'expense' , 'Achat du pain' , '2026-12-14',1),
(200.00 , 'expense' , 'Courses alimentaires' , '2026-12-10',1),
(80.00 , 'expense' , 'Achat des fruits' , '2026-12-08',1),
(120.00 , 'expense' , 'Supermarché' , '2026-12-05',1),

(30.00 , 'expense' , 'Taxi' , '2026-12-14',3),
(100.00 , 'expense' , 'Transport mensuel','2026-12-10',3),
(20.00 , 'expense' , 'Bus' , '2026-12-08',3),
(60.00 , 'expense' , 'Carburant' , '2026-12-05',3),
(40.00 , 'expense' , 'Taxi' , '2026-12-02',3),

(2500.00 , 'expense' , 'Loyer' , '2026-12-01',4),
(150.00 , 'expense' , 'Electricité' , '2026-12-05',4),
(100.00 , 'expense' , 'Eau' , '2026-12-07',4),
(200.00 , 'expense' , 'Internet' , '2026-12-09',4),
(100.00 , 'expense' , 'Entretien logement' , '2026-12-12',4),

(100.00 , 'expense' , 'Médicaments' , '2026-12-03',5),
(200.00 , 'expense' , 'Consultation médicale' , '2026-12-06',5),
(80.00 , 'expense' , 'Pharmacie' , '2026-12-11',5),
(150.00 , 'expense' , 'Analyses médicales' , '2026-12-13',5),
(50.00 , 'expense' , 'Produits de santé' , '2026-12-14',5),

(5000.00 , 'income' , 'Salaire mensuel' , '2026-12-01',6),
(500.00 , 'income' , 'Prime' , '2026-12-05',6),
(300.00 , 'income' , 'Travail freelance' , '2026-12-08',6),
(200.00 , 'income' , 'Revenu supplémentaire' , '2026-12-10',6),
(1000.00 , 'income' , 'Bonus' , '2026-12-15',6),

(100.00 , 'expense' , 'Cinéma' , '2026-12-04',7),
(80.00 , 'expense' , 'Jeux vidéo' , '2026-12-07',7),
(150.00 , 'expense' , 'Restaurant' , '2026-12-09',7),
(60.00 , 'expense' , 'Sortie entre amis' , '2026-12-12',7),
(120.00 , 'expense' , 'Abonnement streaming' , '2026-12-14',7);





SELECT * FROM categories;
SELECT * FROM transactions;
