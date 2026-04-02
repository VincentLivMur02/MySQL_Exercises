/*

Mostra id_ordine e nome_cliente per tutti gli ordini

*/

SELECT ordini.id_ordine, clienti.nome_cliente
FROM clienti
JOIN ordini ON clienti.id_cliente = ordini.id_ordine
ORDER BY ordini.id_ordine ASC; 
