/*

- Dobbiamo generare una lista che dica al magazziniere: "Per ogni negozio, controlla se abbiamo ogni prodotto".

- Obiettivo:
Scrivi una query che mostri il nome_sede del negozio e il nome_prodotto della tua tabella prodotti esistente.

- Attenzione: Non serve la clausola ON perché vogliamo che tutti i negozi siano accoppiati con tutti i prodotti (un "prodotto cartesiano").

*/

USE voti;

-- Creo solo la table "negozi", "Prodotti" già esiste
CREATE TABLE negozi ( 
    id_negozio INT PRIMARY KEY AUTO_INCREMENT,
    nome_sede VARCHAR(50)
);

INSERT INTO negozi ( nome_sede )
VALUES
("Milano Centrale"),
("Roma Tiburtina"),
("Napoli Centrale");

SELECT nome_sede, nome_prodotto 
FROM negozi 
CROSS JOIN prodotti
WHERE nome_prodotto IS NOT NULL;



