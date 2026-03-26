/*

- Obiettivo: Creare una lista leggibile che risponda a requisiti complessi.

- Scrivi una query che mostri:

- Il titolo del libro.

- Il nome della categoria (non l'ID!).

- La data di acquisto formattata come GG-MM-AAAA.

- Il prezzo con il simbolo dell'euro accanto (usa CONCAT(price, ' €')).

- Ma attenzione, voglio solo i risultati che rispettano questi filtri:

- Il libro deve appartenere alla categoria 'Fantasy' o 'Dystopian'.

- Deve essere stato acquistato nel 2026.

- Il prezzo deve essere superiore a 20 €.


---------------------------------------------------

Qualche dritta per aiutarti:
- JOIN: Ti serve per collegare books e categories.

- WHERE con multiple condizioni: Usa gli operatori AND per legare le condizioni e le parentesi tonde se vuoi raggruppare gli OR (es: WHERE (cat = 'A' OR cat = 'B') AND prezzo > 20).

- Formato Data: Usa DATE_FORMAT(date_of_purchase, '%d-%m-%Y').

- Concat: CONCAT(price, ' €') trasforma il numero in una stringa più carina da leggere.

*/

/*
# SBAGLIATO

SELECT title FROM books
JOIN categories WHERE
DATE_FORMAT(date_of_purchase, '%d-%m-%Y') AND
price > 20 AND CONCAT (price, ' €');

*/

# corretto

SELECT 
    b.title, 
    c.category_name, 
    DATE_FORMAT(b.date_of_purchase, '%d-%m-%Y') AS italian_date,
    CONCAT(b.price, ' €') AS euro_price
FROM books b
JOIN categories c ON b.category_id = c.category_id
WHERE 
    (c.category_name = 'Fantasy' OR c.category_name = 'Dystopian')
    AND YEAR(b.date_of_purchase) = 2026
    AND b.price > 20;






