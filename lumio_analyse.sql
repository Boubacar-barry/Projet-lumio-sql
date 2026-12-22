
-- Création de la table clients

CREATE TABLE clients (
    id INTEGER,
    nom VARCHAR,
    zone VARCHAR,
    email VARCHAR
);

-- Création de la table commandes

CREATE TABLE commandes (
    id INTEGER,
    client_id INTEGER,
    produit VARCHAR,
    categorie VARCHAR,
    montant INTEGER,
    semaine INTEGER
);


-- Insertion des clients

INSERT INTO clients VALUES
(1, 'Inès', 'Nord', 'ines@example.com'),
(2, 'Malik', 'Sud', NULL),
(3, 'Sara', 'Centre', 'sara@example.com'),
(4, 'Noé', 'Nord', NULL),
(5, 'Lina', 'Sud', 'lina@example.com');

-- Insertion des commandes

INSERT INTO commandes VALUES
(1, 1, 'riz', 'épicerie', 3600, 1),
(2, 1, 'savon', 'hygiène', 800, 1),
(3, 2, 'huile', 'épicerie', 5000, 1),
(4, 3, 'lait', 'frais', 1500, 2),
(5, 2, 'riz', 'épicerie', 6000, 2),
(6, 4, 'tomates', 'frais', 2400, 2),
(7, 1, 'huile', 'épicerie', 2500, 3),
(8, 3, 'savon', 'hygiène', 1600, 3),
(9, 4, 'sucre', 'épicerie', 5400, 3),
(10, 2, 'lait', 'frais', 3000, 4),
(11, 3, 'riz', 'épicerie', 7200, 4),
(12, 1, 'tomates', 'frais', 1200, 4);



-- 1. SELECT avec WHERE et ORDER BY
-- Afficher les commandes supérieures à 2000,
-- classées du montant le plus élevé au plus faible.

SELECT *
FROM commandes
WHERE montant > 2000
ORDER BY montant DESC;


-- 2. JOIN entre deux tables
-- Afficher les commandes avec les noms des clients.

SELECT
    clients.nom,
    commandes.produit,
    commandes.categorie,
    commandes.montant
FROM commandes
JOIN clients
ON commandes.client_id = clients.id;


-- 3. GROUP BY avec SUM, AVG et HAVING
-- Calculer le chiffre d'affaires et la moyenne
-- par catégorie, pour les catégories dépassant 5000.

SELECT
    categorie,
    SUM(montant) AS chiffre_affaires,
    AVG(montant) AS moyenne
FROM commandes
GROUP BY categorie
HAVING SUM(montant) > 5000
ORDER BY chiffre_affaires DESC;


-- 4. CTE avec deux étapes
-- Étape 1 : calculer les dépenses par client.
-- Étape 2 : sélectionner ceux ayant dépensé plus de 5000.
-- Résultat : afficher le nom et les dépenses de chaque client.

WITH depenses AS (
    SELECT
        client_id,
        SUM(montant) AS total_depense
    FROM commandes
    GROUP BY client_id
),

clients_actifs AS (
    SELECT
        client_id,
        total_depense
    FROM depenses
    WHERE total_depense > 5000
)

SELECT
    clients.nom,
    clients_actifs.total_depense
FROM clients_actifs
JOIN clients
ON clients_actifs.client_id = clients.id
ORDER BY total_depense DESC;


-- 5. WINDOW FUNCTION avec RANK()
-- Classer les clients selon leurs dépenses totales.

SELECT
    clients.nom,
    SUM(commandes.montant) AS total_depense,

    RANK() OVER (
        ORDER BY SUM(commandes.montant) DESC
    ) AS classement

FROM clients
JOIN commandes
ON clients.id = commandes.client_id

GROUP BY clients.id, clients.nom
ORDER BY classement;
