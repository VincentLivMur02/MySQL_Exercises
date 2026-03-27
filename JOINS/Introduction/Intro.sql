/*

# I 3 tipi principali di JOIN che devi conoscere ( COMUNI )

1. INNER JOIN (L'intersezione)
- Restituisce solo le righe che hanno una corrispondenza in entrambe le tabelle.

- Esempio: Vuoi solo gli studenti che hanno sostenuto almeno un esame. Se uno studente non ha esami, sparisce dal risultato.


2. LEFT JOIN (La tabella di sinistra è "sacra")
- Restituisce tutte le righe della tabella a sinistra, anche se non c'è corrispondenza in quella a destra.

- Esempio: Vuoi l'elenco di tutti gli studenti. Se un alunno non ha fatto esami, vedrai il suo nome e, nelle colonne dell'esame, vedrai... indovina? Esatto, dei NULL!


3. RIGHT JOIN
- È l'opposto della Left. 

- Prende tutto ciò che c'è a destra. (Si usa molto meno perché spesso basta invertire l'ordine delle tabelle in una Left Join).

*/



USE voti;

-- Creation of two new tables
CREATE TABLE reparti (
    id_reparto INT PRIMARY KEY,
    nome_reparto VARCHAR(50)
);

--Table "connected" to reparti's table (collegata ai reparti)
CREATE TABLE dipendenti (
    id_dipendente INT PRIMARY KEY,
    nome_dipendente VARCHAR(50),
    id_reparto INT -- Questa è la nostra "chiave" per la JOIN
);

-- Insert of values
INSERT INTO reparti VALUES (1, 'Marketing'), (2, 'Sviluppo'), (3, 'Design');

INSERT INTO dipendenti VALUES 
(101, 'Marco', 1),   -- Lavora in Marketing
(102, 'Sara', 2),    -- Lavora in Sviluppo
(103, 'Luigi', NULL); -- Non ha ancora un reparto assegnato!

-- Prova a scrivere due query e osserva cosa succede a Luigi (che ha il reparto NULL) e al reparto Design (che non ha dipendenti):

SELECT dipendenti.nome_dipendente, reparti.nome_reparto
FROM dipendenti
INNER JOIN reparti ON dipendenti.id_reparto = reparti.id_reparto; 
-- Ritorna solo Marco e Sara con i rispettivi reparti assegnatigli

SELECT dipendenti.nome_dipendente, reparti.nome_reparto
FROM dipendenti
LEFT JOIN reparti ON dipendenti.id_reparto = reparti.id_reparto;
-- Ritorna anche Luigi con un bel NULL nel reparto non assegnatogli

# ------------------------------------------------------------------

/*

# Le JOIN ( MENO COMUNI )
1. FULL JOIN (L'Inclusiva)
- È l'unione di LEFT e RIGHT. 

- Prende tutto da entrambe le tabelle. 

- Se non c'è corrispondenza, mette NULL da una parte o dall'altra.

Nota: MySQL non ha il comando FULL JOIN diretto (si usa un trucco con UNION), ma il concetto è: "Voglio vedere tutti i dipendenti E tutti i reparti, anche quelli vuoti".


2. CROSS JOIN (Il Prodotto Cartesiano)
- Questa è "pericolosa". Combina ogni riga della prima tabella con ogni riga della seconda.

- Se hai 3 dipendenti e 3 reparti, otterrai 9 righe. Non c'è una condizione ON.

- Uso: Generare tutte le combinazioni possibili (es. Taglie vestiti x Colori vestiti).


3. SELF JOIN (Lo Specchio)
- È una JOIN di una tabella con se stessa.

- Uso classico: Quando hai una tabella Dipendenti dove una colonna è id_capo. 

- Il capo è a sua volta un dipendente nella stessa tabella!

*/

-- Per capire la SELF JOIN, dobbiamo modificare leggermente la tabella dipendenti. Immagina che Marco sia il capo di Sara.
ALTER TABLE dipendenti ADD COLUMN id_capo INT;

UPDATE dipendenti SET id_capo = 101 WHERE nome_dipendente = 'Sara'; 
-- Marco (101) è il capo di Sara (102)

-- Scrivi una query che mostri il nome del dipendente e, di fianco, il nome del suo capo. Suggerimento: Devi chiamare la tabella dipendenti due volte usando degli alias (es. FROM dipendenti AS d e JOIN dipendenti AS c).

/* SELECT *
FROM dipendenti AS d JOIN dipendenti AS ci; */ -- ERRORE

-- CORREZZIONE 
/*

Per farla funzionare davvero, dobbiamo dire a SQL: "Prendi la tabella dipendenti (chiamiamola d) e uniscila a se stessa (chiamiamola capo) facendo combaciare l'ID del capo del dipendente con l'ID del dipendente nella tabella dei capi".

*/

SELECT 
    d.nome_dipendente AS Sottoposto, 
    capo.nome_dipendente AS Capo
FROM dipendenti AS d
INNER JOIN dipendenti AS capo ON d.id_capo = capo.id_dipendente;


-- Immagina che l'azienda voglia far provare a ogni dipendente (Marco, Sara, Luigi) ogni reparto esistente per una settimana di prova.

-- Scrivi una query che generi tutte le coppie possibili (Dipendente - Reparto).

SELECT d.nome_dipendente, r.nome_reparto
FROM dipendenti AS d
CROSS JOIN reparti AS r;
