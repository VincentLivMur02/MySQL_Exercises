-- Il "Censimento" dei Prodotti
/*

-- Usiamo la tua tabella prodotti

-- Obiettivo:
Voglio un report che mi dica, per ogni singola categoria, quanti prodotti ci sono. 

Il risultato deve avere due colonne: una con il nome della categoria e una con il numero totale di articoli in quella categoria.

*/

SELECT categoria_prodotto, COUNT(nome_prodotto) AS totale_prodotti
FROM prodotti
GROUP BY categoria_prodotto;