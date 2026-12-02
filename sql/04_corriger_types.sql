-- Correction des types : le bouton SQL du Table output avait cree les colonnes numeriques
-- en DOUBLE PRECISION (champs Integer / Number sans longueur dans Hop).
-- On remet des entiers pour les cles et des NUMERIC(10,2) pour les montants, sans perdre les donnees.

-- 1) Les cles etrangeres doivent etre retirees pendant le changement de type
ALTER TABLE dw.fait_ventes
  DROP CONSTRAINT fk_ventes_temps,
  DROP CONSTRAINT fk_ventes_client,
  DROP CONSTRAINT fk_ventes_produit,
  DROP CONSTRAINT fk_ventes_vendeur;

-- 2) Dimensions
ALTER TABLE dw.dim_temps
  ALTER COLUMN date_sk      TYPE BIGINT,
  ALTER COLUMN jour         TYPE INTEGER,
  ALTER COLUMN jour_semaine TYPE INTEGER,
  ALTER COLUMN mois         TYPE INTEGER,
  ALTER COLUMN trimestre    TYPE INTEGER,
  ALTER COLUMN annee        TYPE INTEGER;

ALTER TABLE dw.dim_client
  ALTER COLUMN client_sk     TYPE BIGINT,
  ALTER COLUMN client_region TYPE TEXT;

ALTER TABLE dw.dim_vendeur
  ALTER COLUMN vendeur_sk     TYPE BIGINT,
  ALTER COLUMN vendeur_region TYPE TEXT;

ALTER TABLE dw.dim_produit
  ALTER COLUMN produit_sk  TYPE BIGINT,
  ALTER COLUMN nb_photos   TYPE INTEGER,
  ALTER COLUMN poids_g     TYPE INTEGER,
  ALTER COLUMN longueur_cm TYPE INTEGER,
  ALTER COLUMN hauteur_cm  TYPE INTEGER,
  ALTER COLUMN largeur_cm  TYPE INTEGER;

-- 3) Table de faits (les montants sont arrondis au centime)
ALTER TABLE dw.fait_ventes
  ALTER COLUMN article_num TYPE INTEGER,
  ALTER COLUMN date_sk     TYPE BIGINT,
  ALTER COLUMN client_sk   TYPE BIGINT,
  ALTER COLUMN produit_sk  TYPE BIGINT,
  ALTER COLUMN vendeur_sk  TYPE BIGINT,
  ALTER COLUMN quantite    TYPE INTEGER,
  ALTER COLUMN prix        TYPE NUMERIC(10,2) USING ROUND(prix::numeric, 2),
  ALTER COLUMN frais_port  TYPE NUMERIC(10,2) USING ROUND(frais_port::numeric, 2),
  ALTER COLUMN montant     TYPE NUMERIC(10,2) USING ROUND(montant::numeric, 2);

-- 4) On remet les cles etrangeres
ALTER TABLE dw.fait_ventes ADD CONSTRAINT fk_ventes_temps   FOREIGN KEY (date_sk)    REFERENCES dw.dim_temps(date_sk);
ALTER TABLE dw.fait_ventes ADD CONSTRAINT fk_ventes_client  FOREIGN KEY (client_sk)  REFERENCES dw.dim_client(client_sk);
ALTER TABLE dw.fait_ventes ADD CONSTRAINT fk_ventes_produit FOREIGN KEY (produit_sk) REFERENCES dw.dim_produit(produit_sk);
ALTER TABLE dw.fait_ventes ADD CONSTRAINT fk_ventes_vendeur FOREIGN KEY (vendeur_sk) REFERENCES dw.dim_vendeur(vendeur_sk);
