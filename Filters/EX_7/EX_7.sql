/*

Trova tutti i clienti che si chiamano esattamente 'Sara', 'Luigi' o 'Anna' in un colpo solo

*/

SELECT nome_cliente
FROM clienti
WHERE nome_cliente IN ('Sara', 'Luigi', 'Anna');