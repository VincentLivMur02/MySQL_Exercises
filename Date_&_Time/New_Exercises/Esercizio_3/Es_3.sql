/*

Mostra il nome del cliente e il totale per tutti gli ordini fatti nel 2022, ordinandoli dal più caro al meno caro.

*/


# sbagliato
/*
SELECT clienti.nome_cliente, ordini.totale
FROM clienti
JOIN ordini ON clienti.id_cliente = ordini.id_cliente
WHERE data_ordine LIKE '2022%';
*/

# corretto
SELECT clienti.nome_cliente, ordini.totale
FROM clienti
JOIN ordini ON clienti.id_cliente = ordini.id_cliente
WHERE YEAR(data_ordine) = 2022
ORDER BY ordini.totale DESC;

