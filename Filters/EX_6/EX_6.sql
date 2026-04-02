/*

Seleziona tutti i record dalla tabella ordini dove l' id_cliente non è stato inserito.

*/

SELECT * FROM ordini
WHERE id_cliente IS NULL;