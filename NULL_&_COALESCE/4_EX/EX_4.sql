USE voti;

-- Pulizia nei filtri (WHERE)
-- Immagina una tabella Prodotti dove alcuni prodotti non hanno una Categoria assegnata (NULL).

-- Obiettivo:
-- Scrivi una query che selezioni tutti i prodotti la cui categoria è 'Alimentari' oppure è mancante (NULL). Invece di usare OR Categoria IS NULL, prova a usare COALESCE per trasformare i NULL in 'Senza Categoria' e poi filtrare.

-- Creazione nuova tabella

CREATE TABLE prodotti (
    id_prodotto INT,
    nome_prodotto VARCHAR(50),
    categoria_prodotto VARCHAR(50)
);

-- Inserimento dati

INSERT INTO prodotti (id_prodotto, nome_prodotto, categoria_prodotto)
VALUES
(1,"Pane", "Alimentari"),
(2,"Martello", NULL),
(3,"Pc", NULL),
(4,"Mortadella", "Alimentari"),
(5,"Simulatore F1", "Gaming"),
(6, NULL, NULL);

-- Filtrare i dati utilizzando WHERE e COALESCE
-- Sostituire NULL con stringa "Senza Categoria"
SELECT nome_prodotto, COALESCE(categoria_prodotto, "Senza Categoria") AS categoria_vuota 
FROM prodotti
WHERE categoria_prodotto IS NULL;


# ALTERNATIVA 
/*

Correzione-parziale: 

L'obiettivo era usare COALESCE proprio nel filtro. Perché? 

Perché se domani volessi cercare sia i prodotti "Alimentari" che quelli senza categoria in un colpo solo, potresti fare così:

*/
SELECT nome_prodotto, COALESCE(categoria_prodotto, 'Senza Categoria') AS categoria_vuota
FROM prodotti
WHERE COALESCE(categoria_prodotto, 'Senza Categoria') = 'Senza Categoria';



