/*

La Classifica dei "Top Spender"
- Proviamo a trasformare la query in un report pulito dove ogni nome appare una sola volta.

- Obiettivo:

    - Mostra il nome_cliente e la somma (SUM) dei suoi ordini.

    - Raggruppa per nome.

    - Ordina il risultato in modo che il cliente che ha speso di più in totale sia il primo della lista.

*/

SELECT nome_cliente, SUM(totale) AS spesa_complessiva -- sommo il totale di ogni cliente
FROM ordini
JOIN clienti ON ordini.id_cliente = clienti.id_cliente
GROUP BY nome_cliente -- raggruppo per nome 
ORDER BY spesa_complessiva DESC; -- classifica finale ordinata in decrescente ( Z - A )