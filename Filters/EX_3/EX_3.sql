/*

Trova tutti i clienti il cui nome inizia con la lettera 'M'.

*/
USE voti;

SELECT nome_cliente
FROM clienti
WHERE nome_cliente LIKE 'M%';