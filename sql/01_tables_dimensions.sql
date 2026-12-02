-- Tables des dimensions (schema dw) : SQL genere par le bouton SQL du Table output de chaque pipeline
-- (les longueurs des champs dans Hop donnent : Integer 15 -> BIGINT, Integer 9 -> INTEGER, String -> TEXT)
CREATE TABLE IF NOT EXISTS dw.dim_temps (
  date_sk      BIGINT,      -- cle AAAAMMJJ
  date_jour    TIMESTAMP,
  jour         INTEGER,
  jour_semaine INTEGER,
  mois         INTEGER,
  trimestre    INTEGER,
  annee        INTEGER
);
CREATE TABLE IF NOT EXISTS dw.dim_client (
  client_sk        BIGINT,  -- cle de substitution
  client_id        TEXT,
  client_unique_id TEXT,
  client_cp        TEXT,
  client_ville     TEXT,
  client_etat      TEXT,
  client_region    TEXT
);
CREATE TABLE IF NOT EXISTS dw.dim_produit (
  produit_sk   BIGINT,      -- cle de substitution
  produit_id   TEXT,
  categorie    TEXT,
  categorie_en TEXT,
  nb_photos    INTEGER,
  poids_g      INTEGER,
  longueur_cm  INTEGER,
  hauteur_cm   INTEGER,
  largeur_cm   INTEGER
);
CREATE TABLE IF NOT EXISTS dw.dim_vendeur (
  vendeur_sk     BIGINT,    -- cle de substitution
  vendeur_id     TEXT,
  vendeur_cp     TEXT,
  vendeur_ville  TEXT,
  vendeur_etat   TEXT,
  vendeur_region TEXT
);
