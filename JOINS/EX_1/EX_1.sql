USE voti;

-- Hai una tabella Ordini (ID_Ordine, ID_Cliente, Totale) e una Clienti (ID_Cliente, Nome).

-- Obiettivo: Mostra il Nome del cliente e il Totale di ogni suo ordine. (Vogliamo vedere solo i clienti che hanno effettivamente comprato qualcosa).

-- 1. Eliminiamo le tabelle vecchie per rifarle pulite
DROP TABLE IF EXISTS ordini;
DROP TABLE IF EXISTS clienti;

-- 2. Creiamo la tabella clienti con la PRIMARY KEY
CREATE TABLE clienti (
    id_cliente INT PRIMARY KEY, -- Fondamentale per la Foreign Key!
    nome_cliente VARCHAR(50) NOT NULL
);

-- 3. Ora la tabella ordini funzionerà perfettamente
CREATE TABLE ordini (
    id_ordine INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT,
    totale INT,
    FOREIGN KEY (id_cliente) REFERENCES clienti(id_cliente)
);

-- Inseriamo dei valori all'interno delle due tabelle
INSERT INTO clienti 
VALUES
(1, "Mario"),
(2, "Sara"),
(3, "Luigi");

INSERT INTO ordini ( id_cliente, totale ) 
VALUES
(1, 100),
(2, 50),
(NULL, 20);

SELECT clienti.id_cliente, clienti.nome_cliente, ordini.id_cliente, ordini.totale
FROM clienti
INNER JOIN ordini
ON clienti.id_cliente = ordini.id_cliente;
-- Luigi non c'è, abbiamo ottenuto solo i clienti che hanno effettivamente speso soldi. Pulito e preciso.

# per essere ancora più veloci nel scrivere query...
/*

SELECT c.nome_cliente, o.totale
FROM clienti AS c
INNER JOIN ordini AS o ON c.id_cliente = o.id_cliente;

*/