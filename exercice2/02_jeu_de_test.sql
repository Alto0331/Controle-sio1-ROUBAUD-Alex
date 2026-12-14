-- ============================================================================
-- Exercice 2 - Jeu de test de la base « facturation »
--
-- Pré-requis : avoir exécuté 01_creation_base.sql
-- Exécution  : mysql -u root -p facturation < exercice2/02_jeu_de_test.sql
--
-- Le script est ré-exécutable : les tables sont vidées avant réinsertion, et
-- les identifiants sont fournis explicitement (les jointures des requêtes de
-- contrôle donnent donc toujours les mêmes résultats).
-- ============================================================================

USE facturation;

-- Vidage dans l'ordre inverse des dépendances (un TRUNCATE sur une table
-- parente exige FOREIGN_KEY_CHECKS = 0).
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE factures_lignes;
TRUNCATE TABLE factures;
TRUNCATE TABLE clients;
SET FOREIGN_KEY_CHECKS = 1;

-- ----------------------------------------------------------------------------
-- Clients
-- ----------------------------------------------------------------------------
INSERT INTO clients (id, nom, email, telephone, adresse, code_postal, ville) VALUES
  (1, 'Boulangerie Dupain',   'contact@dupain.fr',      '02 40 12 34 56', '12 rue des Fours',       '44000', 'Nantes'),
  (2, 'Garage Martin',        'atelier@garage-martin.fr','02 40 98 76 54', '5 avenue de la Gare',    '44100', 'Nantes'),
  (3, 'Studio Photo Lumière', 'hello@studio-lumiere.fr','02 99 45 67 89', '8 rue de la Vilaine',    '35000', 'Rennes'),
  (4, 'SARL Tech Ouest',      'compta@tech-ouest.fr',  '02 41 23 45 67', '30 boulevard Foch',      '49000', 'Angers');

-- ----------------------------------------------------------------------------
-- Factures (3 clients différents, 4 factures, 3 statuts différents)
-- ----------------------------------------------------------------------------
INSERT INTO factures (id, numero, client_id, date_facture, statut) VALUES
  (1, 'FAC-2024-001', 1, '2024-03-04', 'payee'),
  (2, 'FAC-2024-002', 2, '2024-03-11', 'emise'),
  (3, 'FAC-2024-003', 3, '2024-03-18', 'emise'),
  (4, 'FAC-2024-004', 4, '2024-04-02', 'brouillon');

-- ----------------------------------------------------------------------------
-- Lignes de facture (2 lignes par facture, TVA à 20 %)
-- ----------------------------------------------------------------------------
INSERT INTO factures_lignes (id, facture_id, designation, quantite, prix_unitaire_ht, taux_tva) VALUES
  (1, 1, 'Création de site vitrine',        1.00, 1200.00, 20.00),
  (2, 1, 'Hébergement annuel',              1.00,   90.00, 20.00),
  (3, 2, 'Maintenance mensuelle',           3.00,   45.00, 20.00),
  (4, 2, 'Forfait déplacement',             1.00,   60.00, 20.00),
  (5, 3, 'Retouche photo (par image)',     10.00,   15.50, 20.00),
  (6, 3, 'Tirage papier A3',               25.00,    2.40, 20.00),
  (7, 4, 'Refonte graphique du site',       1.00,  850.00, 20.00),
  (8, 4, 'Formation WordPress (demi-journée)', 2.00, 350.00, 20.00);

-- ----------------------------------------------------------------------------
-- Contrôle : nombre de lignes insérées
-- ----------------------------------------------------------------------------
SELECT 'clients'         AS table_, COUNT(*) AS nb_lignes FROM clients
UNION ALL
SELECT 'factures'        AS table_, COUNT(*) AS nb_lignes FROM factures
UNION ALL
SELECT 'factures_lignes' AS table_, COUNT(*) AS nb_lignes FROM factures_lignes;

-- ----------------------------------------------------------------------------
-- Contrôle : totaux HT, TVA et TTC par facture
-- ----------------------------------------------------------------------------
SELECT f.numero,
       f.date_facture,
       f.statut,
       c.nom                              AS client,
       SUM(l.quantite * l.prix_unitaire_ht) AS total_ht,
       SUM(l.quantite * l.prix_unitaire_ht * l.taux_tva / 100) AS total_tva,
       SUM(l.quantite * l.prix_unitaire_ht * (1 + l.taux_tva / 100)) AS total_ttc
FROM   factures f
JOIN   clients c         ON c.id = f.client_id
JOIN   factures_lignes l ON l.facture_id = f.id
GROUP  BY f.id, f.numero, f.date_facture, f.statut, c.nom
ORDER  BY f.numero;

-- ----------------------------------------------------------------------------
-- Contrôle : reste-t-il des factures sans ligne ?
-- ----------------------------------------------------------------------------
SELECT f.numero, c.nom AS client
FROM   factures f
JOIN   clients c ON c.id = f.client_id
LEFT JOIN factures_lignes l ON l.facture_id = f.id
WHERE  l.id IS NULL;
