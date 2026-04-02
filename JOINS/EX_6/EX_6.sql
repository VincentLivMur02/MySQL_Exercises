/*

Usa una LEFT JOIN per vedere tutti i clienti, anche quelli che non hanno mai fatto un ordine

*/

SELECT COALESCE(ordini.id_ordine, 'Nessun ordine'), clienti.nome_cliente
FROM clienti
LEFT JOIN ordini ON clienti.id_cliente = ordini.id_ordine;