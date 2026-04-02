/*

Trova tutti gli ordini effettuati da clienti il cui nome finisce per 'o'

*/

SELECT clienti.nome_cliente, COUNT(ordini.totale) AS numero_ordini
FROM clienti
LEFT JOIN ordini ON clienti.id_cliente = ordini.id_cliente
GROUP BY clienti.nome_cliente
HAVING nome_cliente LIKE '%o';
