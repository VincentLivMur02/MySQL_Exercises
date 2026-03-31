# Il Report dei "Grandi Ordini"
/*

- Immagina di voler premiare i clienti che fanno acquisti importanti, ma vuoi escludere dal conteggio tutti i piccoli ordini "di prova" (quelli sotto i 10 euro).

- Obiettivo:
    - Per ogni cliente, calcola la somma totale dei suoi ordini. Però attenzione:

    - Filtro 1 (Sulle righe): Considera solo i singoli ordini che hanno un totale maggiore di 10 (usa WHERE).

    - Raggruppamento: Dividi i risultati per id_cliente (usa GROUP BY).

    - Filtro 2 (Sui gruppi): Mostra solo i clienti che, dopo aver sommato questi ordini, hanno una spesa complessiva superiore a 60 (usa HAVING).

*/

USE voti;

# inserimento di nuovi clienti e nuovi ordini

INSERT INTO clienti (id_cliente, nome_cliente)
VALUES
(4, 'Anna'),
(5, 'Marco'),
(6, 'Carlo'),
(7, 'Paolo'),
(8, 'Elena'),
(9, 'Francesco'),
(10, 'Chiara'),
(11, 'Davide'),
(12, 'Martina'),
(13, 'Simone'),
(14, 'Alessia'),
(15, 'Giorgio'),
(16, 'Valentina'),
(17, 'Andrea');

INSERT INTO ordini (id_ordine, id_cliente, totale)
VALUES
(4, 4, NULL),
(5, 5, 5),      
(6, NULL, NULL),
(7, 7, 100),
(8, 8, 9),      
(9, 9, 15),
(10, NULL, NULL),    
(11, 11, 24),   
(12, 12, 560),    
(13, 13, 1),    
(14, 14, 70),    
(NULL, NULL, 3),    
(15, 15, 3),    
(16, NULL, 123),   
(NULL, NULL, NULL),    
(17, 17, 234);    

# sbagliato
/*
SELECT id_cliente
FROM ordini
WHERE totale > 10           
GROUP BY id_cliente         
HAVING COUNT(totale > 60);  
*/

# corretto
SELECT id_cliente, SUM(totale) AS spesa_totale
FROM ordini
WHERE totale > 10                                   -- filtro ordini che sono MAGGIORI di 10
GROUP BY id_cliente                                 -- divisone dei risultati per id_cliente
HAVING SUM(totale) > 60;                            -- mostrare solo i clienti che hanno una spesa coplessiva che superi 60


# query "Master"
/*
SELECT 
    COALESCE(clienti.nome_cliente, 'Cliente Non Registrato') AS nome,
    SUM(ordini.totale) AS spesa_totale
FROM ordini
LEFT JOIN clienti ON ordini.id_cliente = clienti.id_cliente
WHERE ordini.totale > 10
GROUP BY ordini.id_cliente, clienti.nome_cliente
HAVING SUM(ordini.totale) > 60;
*/