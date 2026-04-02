/*

Trova tutti i clienti che hanno nel nome la sequenza di lettere 'ro'

*/

USE voti;

SELECT nome_cliente
FROM clienti
WHERE nome_cliente LIKE '%ro%';