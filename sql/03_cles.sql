-- Cles primaires et etrangeres du schema en etoile (schema dw)
-- A executer apres le premier chargement des tables.

-- 1) Controle avant les cles etrangeres : chaque vente doit trouver sa dimension (resultat attendu : 0 | 0 | 0 | 0)
SELECT
  COUNT(*) FILTER (WHERE t.date_sk    IS NULL) AS sans_date,
  COUNT(*) FILTER (WHERE c.client_sk  IS NULL) AS sans_client,
  COUNT(*) FILTER (WHERE p.produit_sk IS NULL) AS sans_produit,
  COUNT(*) FILTER (WHERE v.vendeur_sk IS NULL) AS sans_vendeur
FROM dw.fait_ventes f
LEFT JOIN dw.dim_temps   t ON f.date_sk    = t.date_sk
LEFT JOIN dw.dim_client  c ON f.client_sk  = c.client_sk
LEFT JOIN dw.dim_produit p ON f.produit_sk = p.produit_sk
LEFT JOIN dw.dim_vendeur v ON f.vendeur_sk = v.vendeur_sk;

-- 2) Cles primaires
ALTER TABLE dw.dim_temps   ADD CONSTRAINT pk_dim_temps   PRIMARY KEY (date_sk);
ALTER TABLE dw.dim_client  ADD CONSTRAINT pk_dim_client  PRIMARY KEY (client_sk);
ALTER TABLE dw.dim_produit ADD CONSTRAINT pk_dim_produit PRIMARY KEY (produit_sk);
ALTER TABLE dw.dim_vendeur ADD CONSTRAINT pk_dim_vendeur PRIMARY KEY (vendeur_sk);
ALTER TABLE dw.fait_ventes ADD CONSTRAINT pk_fait_ventes PRIMARY KEY (commande_id, article_num);

-- 3) Cles etrangeres
ALTER TABLE dw.fait_ventes ADD CONSTRAINT fk_ventes_temps   FOREIGN KEY (date_sk)    REFERENCES dw.dim_temps(date_sk);
ALTER TABLE dw.fait_ventes ADD CONSTRAINT fk_ventes_client  FOREIGN KEY (client_sk)  REFERENCES dw.dim_client(client_sk);
ALTER TABLE dw.fait_ventes ADD CONSTRAINT fk_ventes_produit FOREIGN KEY (produit_sk) REFERENCES dw.dim_produit(produit_sk);
ALTER TABLE dw.fait_ventes ADD CONSTRAINT fk_ventes_vendeur FOREIGN KEY (vendeur_sk) REFERENCES dw.dim_vendeur(vendeur_sk);

-- 4) Verification : 5 cles primaires + 4 cles etrangeres
SELECT conrelid::regclass AS table_name, conname AS contrainte, pg_get_constraintdef(oid) AS definition
FROM pg_constraint
WHERE connamespace = 'dw'::regnamespace AND contype IN ('p', 'f');
