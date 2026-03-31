CREATE DATABASE supermarche;
USE supermarche;

CREATE TABLE utilisateur (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL,
    mot_de_passe VARCHAR(255) NOT NULL
);

CREATE TABLE caisse (
    id INT AUTO_INCREMENT PRIMARY KEY,
    numero INT NOT NULL UNIQUE,  
    libelle VARCHAR(100) NOT NULL    
);

CREATE TABLE produit (
    id INT AUTO_INCREMENT PRIMARY KEY,
    designation VARCHAR(200) NOT NULL,
    prix_unitaire DECIMAL(10,2) NOT NULL,
    quantite_stock INT NOT NULL DEFAULT 0,
    unite VARCHAR(20) NOT NULL  
);

CREATE TABLE achat (
    id INT AUTO_INCREMENT PRIMARY KEY,
    caisse_id INT NOT NULL,
    id_produit INT NOT NULL,
    date_achat DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    quantite_produit INT NOT NULL,
    montant_total DECIMAL(10,2) NOT NULL , 
    FOREIGN KEY (caisse_id) REFERENCES caisse(id),
    FOREIGN KEY (id_produit) REFERENCES produit(id)
);

INSERT INTO caisse (numero, libelle) VALUES
(1, 'Caisse 1'),
(2, 'Caisse 2');

INSERT INTO produit (designation, prix_unitaire, quantite_stock, unite) VALUES
('Riz blanc',          2500.00, 200, 'kg'),
('Huile végétale',      4800.00, 150,'L'),
('Lait concentré sucré', 3200.00, 500,'pce'),
('Savon de ménage',    1500.00, 500,'pce'),
('Sucre blanc',        2200.00, 200,'kg');