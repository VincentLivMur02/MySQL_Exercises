/*

Mostra il nome del cliente e la somma dei suoi ordini.

*/

SELECT clienti.nome_cliente, SUM(ordini.totale) AS spesa_totale
FROM clienti
RIGHT JOIN ordini ON clienti.id_cliente = ordini.id_cliente
GROUP BY clienti.nome_cliente;
