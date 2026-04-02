/*

Mostra solo gli ordini effettuati nell'ultima settimana rispetto a oggi.

*/

# sbagliato
/*

SELECT data_ordine, DATE_SUB(data_ordine, INTERVAL 1 WEEK)
FROM ordini;

*/


# corretto
SELECT id_ordine, data_ordine, totale
FROM ordini
WHERE data_ordine BETWEEN DATE_SUB(CURDATE(), INTERVAL 7 DAY) AND CURDATE();

# opzione aggiuntiva 
/*

SELECT * FROM ordini
WHERE DATEDIFF(CURDATE(), data_ordine) <= 7;

*/


