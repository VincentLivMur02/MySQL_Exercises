/*

Seleziona tutti gli ordini che hanno un totale compreso tra 30 e 100 euro, estremi inclusi.

*/

USE voti;

SELECT id_ordine, totale
FROM ordini
WHERE totale BETWEEN 30 AND 100; 