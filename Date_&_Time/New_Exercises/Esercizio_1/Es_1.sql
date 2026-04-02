/*

Seleziona tutti gli ordini effettuati oggi.

*/

SELECT id_ordine FROM ordini
WHERE data_ordine = CURDATE();