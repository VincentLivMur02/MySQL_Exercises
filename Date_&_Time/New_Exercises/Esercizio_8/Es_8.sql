/*

Trova tutti gli ordini fatti nella "primavera" del 2024 (ovvero con mese compreso tra 3 e 5).

*/

# sbagliato
/*
SELECT id_ordine, MONTH(data_ordine) BETWEEN 3 AND 5 AS ordini_primaverili
FROM ordini;
*/

# corretto 
SELECT id_ordine, data_ordine
FROM ordini
WHERE MONTH(data_ordine) BETWEEN 3 AND 5 
  AND YEAR(data_ordine) = 2024;