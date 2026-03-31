-- Analisi Incassi
/*

-- Usiamo la tabella ordini

-- Obiettivo:
Voglio un report che per ogni cliente (usando id_cliente) mi mostri tre cose:

    - Il totale complessivo che ha speso (la somma).

    - La spesa media per singolo ordine.

    - Il numero di ordini effettuati.

*/

SELECT id_cliente, 
SUM(totale) AS totale_speso, 
AVG(totale) AS media_ordine, 
COUNT(*) AS numero_ordini
FROM ordini
GROUP BY id_cliente;