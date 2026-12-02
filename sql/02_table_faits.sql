-- Table de faits (schema dw) : grain = un article d'une commande
CREATE TABLE IF NOT EXISTS dw.fait_ventes (
  commande_id     TEXT,            -- dimension degeneree (numero de commande)
  article_num     INTEGER,         -- position de l'article dans la commande
  date_sk         BIGINT,          -- -> dim_temps
  client_sk       BIGINT,          -- -> dim_client
  produit_sk      BIGINT,          -- -> dim_produit
  vendeur_sk      BIGINT,          -- -> dim_vendeur
  statut_commande TEXT,
  quantite        INTEGER,         -- toujours 1 : une ligne = un article
  prix            NUMERIC(10,2),
  frais_port      NUMERIC(10,2),
  montant         NUMERIC(10,2)    -- prix + frais_port
);
