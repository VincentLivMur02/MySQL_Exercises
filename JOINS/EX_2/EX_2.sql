/*

-- Ora vogliamo fare il contrario: vogliamo vedere tutti i clienti, anche Luigi che non ha comprato nulla.

- Obiettivo:

-- Usa una LEFT JOIN.

-- Se il totale dell'ordine è NULL (perché il cliente non ha ordini), usa COALESCE per mostrare 0.

*/

USE voti;

SELECT c.nome_cliente, COALESCE( o.totale, 0 ) AS nessun_ordine
FROM clienti AS c
LEFT JOIN ordini AS o ON c.id_cliente = o.id_cliente;

/*

- LEFT JOIN: Garantisce che ogni cliente nel database (compreso Luigi) appaia nel risultato.

- COALESCE(o.totale, 0): Gestione elegante per l'assenza di dati. Senza questo, Luigi avrebbe avuto NULL come totale.

- Alias (c e o): Rendono il codice molto più leggibile e veloce da scrivere.

*/


