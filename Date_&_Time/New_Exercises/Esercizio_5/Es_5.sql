/*

Seleziona tutti gli ordini effettuati in un giorno specifico del mese, ad esempio il 15 di qualsiasi mese e anno.

*/

SELECT id_ordine FROM ordini
WHERE DAY(data_ordine) = 15;