-- =====================================================================
-- Bars de Dijon - schéma
-- Exécuté par le vérificateur sur une base vide, dans le schéma public.
-- Pas de CREATE SCHEMA, pas de CREATE DATABASE.
-- =====================================================================

-- Vos tables (CREATE TABLE ...) avec leurs contraintes.


-- ---------------------------------------------------------------------
-- Contrat imposé : ces trois vues, avec exactement ces noms de colonnes.
-- Le vérificateur calcule les résultats attendus à partir d'elles.
-- ---------------------------------------------------------------------
-- CREATE VIEW v_quartier AS SELECT ... AS quartier FROM ...;
-- CREATE VIEW v_bar      AS SELECT ... AS bar, ... AS quartier FROM ...;
-- CREATE VIEW v_offre    AS SELECT ... AS bar, ... AS biere, ... AS style,
--                                   ... AS volume_cl, ... AS prix,
--                                   ... AS prix_happy_hour,
--                                   ... AS date_debut, ... AS date_fin
--                            FROM ...;
