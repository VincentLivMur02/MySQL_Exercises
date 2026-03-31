/*

- Tabella di Test (Focus su TRUNCATE)
- In genere, non si usa TRUNCATE sulla tabella principale se ci sono dati importanti. Creiamone una "usa e getta" per fare pratica.

- Obiettivo:

    - Crea una tabella chiamata test_pulizia con due colonne: id (INT) e nota (VARCHAR).

    - Inserisci 3 righe a caso.

    - Usa il comando per svuotarla completamente in un colpo solo, senza eliminare la tabella stessa.

*/

USE voti;


CREATE TABLE test_pulizia (
    id INT,
    nota VARCHAR(255)
);

INSERT INTO test_pulizia (id, nota)
VALUES
(1, 'Pulizia giornaliera ufficio'),
(2, 'Sanificazione cucina'),
(3, 'Lavaggio finestre'),
(4, 'Rimozione polvere scaffali'),
(5, 'Disinfezione bagni'),
(6, 'Pulizia pavimenti'),
(7, 'Igienizzazione aria condizionata'),
(8, 'Smaltimento rifiuti'),
(9, 'Pulizia computer e tastiere'),
(10, 'Controllo forniture detergenti');

TRUNCATE TABLE test_pulizia;

SELECT * FROM test_pulizia;

INSERT INTO test_pulizia (id, nota)
VALUES
(11, 'Pulire casa'),
(12, 'Aspirapolvere da disinfettare'),
(13, 'Lavavetri da sgrassare');
