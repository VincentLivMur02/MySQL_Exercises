# La Selezione dei Gruppi
/*

- Obiettivo:
    - Sempre sulla tabella ordini, calcola il numero di ordini effettuati da ogni cliente. Però, nel risultato finale, voglio vedere solo i clienti che hanno effettuato più di 2 ordini.

    - Regola: Se un cliente ha fatto solo 1 o 2 ordini, deve sparire dal report finale.

*/

USE voti;

/*

# non affine alla consegna

# aggiungo una nuova colonna nella tabella ordini
ALTER TABLE ordini
ADD COLUMN ordini_effettuati INT;

# creo uno swtich case per inserire gli ordini di tutti i clienti
UPDATE ordini
SET ordini_effettuati = CASE id_cliente
    WHEN 1 THEN 1
    WHEN 2 THEN 3
    WHEN 3 THEN 4
    WHEN 4 THEN 1
    WHEN 5 THEN 5
    WHEN 6 THEN 1
    WHEN 7 THEN 3
    WHEN 8 THEN 4
    WHEN 9 THEN 1
    WHEN 10 THEN 6
    WHEN 11 THEN 1
    WHEN 12 THEN 3
    WHEN 13 THEN 4
    WHEN 14 THEN 1
    WHEN 15 THEN 5
    WHEN 16 THEN 1
    WHEN 17 THEN 3
    ELSE 3
END;

*/

/*
SELECT ordini_effettuati, COUNT(*)
FROM ordini
GROUP BY ordini_effettuati
HAVING COUNT(*) > 2;
*/


# Correzzioe esercizio
ALTER TABLE ordini
DROP COLUMN ordini_effettuati;

# per vedere il nome del cliente che ha effettuato più di 2 ordini
INSERT INTO ordini (id_cliente, totale) VALUES (1, 50), (1, 25), (1, 30); -- inserisco nel cliente con ID 1 altri 3 ordini effettuati + 1 che era già al suo interno

# selezione il cliente che ha effettuato più di due ordini
SELECT clienti.nome_cliente, COUNT(*) AS numero_ordini
FROM clienti
INNER JOIN ordini ON clienti.id_cliente = ordini.id_cliente
GROUP BY clienti.nome_cliente
HAVING COUNT(*) > 2; -- Mario è l'unico cliente che ha 3 ordini + 1 effettuati


