# Entrepôt de données Olist (Apache Hop + PostgreSQL)

Mini-projet du module Data Warehouse (DSI3, ISET Charguia).

À partir des données e-commerce brésiliennes **Olist**, j'ai conçu un schéma en étoile et je l'ai alimenté avec Apache Hop.

## Contenu
- `sql/` : création des tables de dimensions, de la table de faits et des clés
- `hop/` : pipelines de chargement (dim_client, dim_produit, dim_vendeur, dim_temps, fait_ventes) et workflow principal `wf_principal.hwf`
- `metadata/` : connexion Hop `olist_dwh` (mot de passe à renseigner)
- `captures/` : schéma en étoile, pipelines et résultats
- `Compte_rendu_mini_projet_Olist.docx` : rapport

## Technologies
Apache Hop · PostgreSQL · SQL · Metabase

## Lancer le projet
1. Télécharger le jeu de données [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) (licence CC BY-NC-SA 4.0) et placer les CSV dans `data/`.
2. Créer la base PostgreSQL `olist_dwh`.
3. Ouvrir le projet dans Hop, renseigner le mot de passe de la connexion `olist_dwh`.
4. Exécuter `hop/wf_principal.hwf`.
