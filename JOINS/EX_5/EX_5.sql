/*

Mostra i nomi dei clienti che hanno fatto ordini superiori a 100 euro.

*/


# sbagliato
/*
SELECT clienti.nome_cliente, COUNT(ordini.totale) > 100 AS spesa_max
FROM clienti
LEFT JOIN ordini ON clienti.nome_cliente = ordini.id_ordine
GROUP BY ordini.totale;
*/


# corretto
SELECT clienti.nome_cliente, ordini.totale
FROM clienti
INNER JOIN ordini ON clienti.id_cliente = ordini.id_cliente
WHERE ordini.totale > 100;