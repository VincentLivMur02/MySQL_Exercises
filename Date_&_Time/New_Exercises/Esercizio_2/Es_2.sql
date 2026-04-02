/*

Trova tutti gli ordini fatti tra il 1° Marzo 2024 e il 31 Marzo 2024.

*/

# sbagliato
/*
SELECT data_ordine
FROM ordini
WHERE data_ordine BETWEEN '2024-03-01' AND '2024-03-31';
*/

# corretto
SELECT id_ordine, id_cliente, totale, data_ordine
FROM ordini
WHERE data_ordine BETWEEN '2024-03-01' AND '2024-03-31';