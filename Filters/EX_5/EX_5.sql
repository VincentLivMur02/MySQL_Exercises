/*

Seleziona tutti gli ordini che NON sono compresi nell'intervallo tra 10 e 50 euro.

*/

SELECT id_ordine, totale
FROM ordini
WHERE totale NOT BETWEEN 10 AND 50;