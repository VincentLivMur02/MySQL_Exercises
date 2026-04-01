/*

- Mostra il nome_cliente e la somma dei suoi ordini.

- Raggruppa per nome.

- Ordina la classifica finale in modo che chi ha speso di più in totale sia al primo posto.

*/

SELECT clienti.nome_cliente, SUM(ordini.totale) AS spesa_totale -- sommo il totale di ogni cliente
FROM ordini
JOIN clienti ON ordini.id_cliente = clienti.id_cliente
GROUP BY clienti.nome_cliente -- raggruppo per nome 
ORDER BY spesa_totale DESC; -- classifica finale ordinata in decrescente ( Z - A )