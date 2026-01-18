-- 1. Création du schéma ventes_dw
CREATE SCHEMA IF NOT EXISTS ventes_dw;

-- 2. Création des tables de dimensions
-- Table Clients
CREATE TABLE ventes_dw.clients (
    client_id INT PRIMARY KEY,
    nom VARCHAR(100),
    ville VARCHAR(50),
    pays VARCHAR(50),
    segment VARCHAR(50)
);

-- Table Produits
CREATE TABLE ventes_dw.produits (
    produit_id INT PRIMARY KEY,
    nom_produit VARCHAR(100),
    categorie VARCHAR(50),
    prix NUMERIC(10,2)
);

-- Table Temps
CREATE TABLE ventes_dw.temps (
    date_id DATE PRIMARY KEY,
    annee INT,
    trimestre INT,
    mois INT,
    jour INT
);

-- 3. Création de la table de faits
CREATE TABLE ventes_dw.ventes (
    vente_id INT PRIMARY KEY,
    client_id INT REFERENCES ventes_dw.clients(client_id),
    produit_id INT REFERENCES ventes_dw.produits(produit_id),
    date_id DATE REFERENCES ventes_dw.temps(date_id),
    quantite INT,
    montant NUMERIC(10,2)
);

