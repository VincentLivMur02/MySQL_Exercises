/*

Mostra il nome del cliente e quanti ordini ha fatto

*/

SELECT clienti.nome_cliente, COUNT(ordini.totale) AS numero_ordini
FROM clienti
LEFT JOIN ordini ON clienti.id_cliente = ordini.id_cliente
GROUP BY clienti.nome_cliente;