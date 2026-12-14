-- ============================================================================
-- Exercice 2 - Partie A : script de création de la base « facturation »
-- Base de données de facturation d'une petite entreprise
--
-- SGBD      : MySQL 8 (compatible MariaDB 10.x)
-- Exécution : mysql -u root -p < exercice2/01_creation_base.sql
--             mysql -u root -p < exercice2/01_creation_base.sql   (2e fois : OK)
--
-- Idempotence (question 3) : le script commence par un DROP DATABASE IF EXISTS.
-- Quel que soit l'état de départ (base absente, base existante avec ou sans
-- tables), on repart donc toujours d'une base vide et les CREATE TABLE ne
-- peuvent ni échouer sur un doublon, ni hériter d'anciennes données.
-- Seul un avertissement « Unknown database » peut apparaître au premier
-- passage, il n'est pas bloquant.
-- ============================================================================

DROP DATABASE IF EXISTS facturation;

-- Base créée en utf8mb4 : accents, symboles (€) et caractères emoji acceptés
-- dans les données comme dans les noms de colonnes.
CREATE DATABASE facturation
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE facturation;

-- ----------------------------------------------------------------------------
-- 1) clients : les personnes ou entreprises facturées
-- ----------------------------------------------------------------------------
CREATE TABLE clients (
  id          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  nom         VARCHAR(120) NOT NULL,                -- nom ou raison sociale
  email       VARCHAR(180) NOT NULL,                -- un client = un email
  telephone   VARCHAR(20)      NULL,
  adresse     VARCHAR(180)     NULL,
  code_postal VARCHAR(10)      NULL,
  ville       VARCHAR(100)     NULL,
  cree_le     DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uk_clients_email (email)
) ENGINE = InnoDB
  DEFAULT CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- 2) factures : un en-tête de facture par client
--    Un client ne peut pas être supprimé tant qu'il a des factures
--    (ON DELETE RESTRICT) : on ne doit pas perdre de pièce comptable.
-- ----------------------------------------------------------------------------
CREATE TABLE factures (
  id           INT UNSIGNED NOT NULL AUTO_INCREMENT,
  numero       VARCHAR(20)  NOT NULL,               -- ex. FAC-2024-001
  client_id    INT UNSIGNED NOT NULL,
  date_facture DATE         NOT NULL,
  statut       ENUM('brouillon', 'emise', 'payee', 'annulee')
                            NOT NULL DEFAULT 'brouillon',
  cree_le      DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uk_factures_numero (numero),
  KEY idx_factures_client (client_id),
  KEY idx_factures_date (date_facture),
  CONSTRAINT fk_factures_clients
    FOREIGN KEY (client_id) REFERENCES clients (id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
) ENGINE = InnoDB
  DEFAULT CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- 3) factures_lignes : le détail de chaque facture
--    DECIMAL (et non FLOAT) pour les montants : pas d'erreur d'arrondi.
--    La suppression d'une facture supprime ses lignes (ON DELETE CASCADE).
--    Montant de la ligne = quantite * prix_unitaire_ht *(1 + taux_tva/100)
-- ----------------------------------------------------------------------------
CREATE TABLE factures_lignes (
  id               INT UNSIGNED  NOT NULL AUTO_INCREMENT,
  facture_id       INT UNSIGNED  NOT NULL,
  designation      VARCHAR(180)  NOT NULL,
  quantite         DECIMAL(10,2) NOT NULL DEFAULT 1.00,
  prix_unitaire_ht DECIMAL(10,2) NOT NULL,
  taux_tva         DECIMAL(5,2)  NOT NULL DEFAULT 20.00,
  PRIMARY KEY (id),
  KEY idx_lignes_facture (facture_id),
  CONSTRAINT fk_lignes_factures
    FOREIGN KEY (facture_id) REFERENCES factures (id)
    ON DELETE CASCADE
    ON UPDATE CASCADE
) ENGINE = InnoDB
  DEFAULT CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- Vérification : les trois tables doivent exister, base vide, en utf8mb4
-- ----------------------------------------------------------------------------
SHOW TABLES;

SELECT table_name, table_collation
FROM   information_schema.tables
WHERE  table_schema = 'facturation'
ORDER  BY table_name;
