/*

Mostra il nome_cliente e solo il numero del mese in cui ha effettuato l'ordine.

*/

# sbagliato
/*
SELECT clienti.nome_cliente, ordini.data_ordine
FROM clienti
JOIN ordini ON clienti.id_cliente = ordini.id_ordine 
HAVING MONTH('2024-01-01');
*/

# Devo prendere solo la data del mese.. Non mi trovo

# corretto
SELECT 
    clienti.nome_cliente, 
    MONTH(ordini.data_ordine) AS numero_mese
FROM clienti
JOIN ordini ON clienti.id_cliente = ordini.id_cliente;