-- =====================================================================
-- Cinémas de Dijon - schéma
-- Exécuté par le vérificateur sur une base vide, dans le schéma public.
-- Pas de CREATE SCHEMA, pas de CREATE DATABASE.
-- =====================================================================

-- Vos tables (CREATE TABLE ...) avec leurs contraintes.


-- ---------------------------------------------------------------------
-- Contrat imposé : ces trois vues, avec exactement ces noms de colonnes.
-- Le vérificateur calcule les résultats attendus à partir d'elles.
-- ---------------------------------------------------------------------
-- CREATE VIEW v_cinema AS SELECT ... AS cinema FROM ...;
-- CREATE VIEW v_film   AS SELECT ... AS film, ... AS genre, ... AS duree_min FROM ...;
-- CREATE VIEW v_seance AS SELECT ... AS cinema, ... AS salle, ... AS film,
--                                ... AS debut, ... AS capacite,
--                                ... AS places_vendues, ... AS prix
--                         FROM ...;
CREATE TABLE CINEMA (
    nom VARCHAR PRIMARY KEY, 
    adresse VARCHAR
    );

CREATE TABLE FILM (
    titre VARCHAR PRIMARY KEY,
    code_ccd CHAR(6) NOT NULL UNIQUE,
    genre VARCHAR,
    duree_min INT,
    annee_sortie INT
);

CREATE TABLE SALLE(
    cinema_nom VARCHAR PRIMARY KEY,
    nom VARCHAR PRIMARY KEY,
    capacite INT,
    FOREIGN KEY (cinema_nom) REFERENCES CINEMA(nom)
);

CREATE TABLE SCEANCE (
    id_seance INT PRIMARY KEY,
    cinema_nom VARCHAR FOREIGN 
);
