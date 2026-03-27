-- La classifica premi (Logica a più livelli)
-- Il COALESCE può accettare più di due argomenti. Restituisce il primo che non è NULL.

-- Obiettivo: Crea una tabella "Gara". Scrivi una query che mostri la colonna Entrata_Effettiva.
-- La logica deve essere:

    -- Se c'è il Premio_Sponsor, prendi quello.

    -- Altrimenti, se c'è il Premio_Gara, prendi quello.

    -- Se mancano entrambi, prendi il Rimborso_Base.

USE voti;

-- Creazione Tabella
CREATE TABLE gara (
    nome_atleta VARCHAR(50),
    premio_sponsor INT,
    premio_gara INT,
    rimborso_base INT
);

-- Inserire i valori
INSERT INTO gara (nome_atleta, premio_sponsor, premio_gara, rimborso_base)
VALUES
("Mario", 500, 1000, NULL),
("Roberta", NULL, 2000, NULL),
("Serena", NULL, NULL, 150),
("Sara", 230, NULL, 500),
("Manuele", NULL, 2300, NULL),
("Italo", 450, NULL, NULL);

-- Entrata_Effettiva di ogni atleta

# sbagliato
/*SELECT IF( 
    COALESCE(premio_sponsor, premio_gara, rimborso_base), rimborso_base
)
AS entrata_effettiva 
FROM gara;*/


# corretto
SELECT nome_atleta,
    COALESCE(premio_sponsor, premio_gara, rimborso_base) AS entrata_effettiva
FROM gara;

-- IF in MySQL richiede una condizione (es. IF(voto > 5, 'Bene', 'Male')). 
-- NON abbiamo bisogno qui, perché COALESCE fa già tutto il lavoro di scelta da solo. 

# spiegazione
/*

SQL guarderà la riga di ogni atleta:

1. C'è il premio_sponsor? Se sì, lo prende e passa al prossimo atleta.

2. È NULL? Allora guarda se c'è il premio_gara.

3. È NULL anche quello? Allora si "arrende" e prende il rimborso_base.

*/






