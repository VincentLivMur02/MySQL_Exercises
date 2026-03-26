USE Books;

/* Esercizio 1: Creazione e Inserimento (DDL & DML)

- Obiettivo: Creare l'ambiente di lavoro.

- Scrivi lo statement per creare la tabella Libri. Assicurati che id sia la chiave primaria e che si autoincrementi.

- Inserisci tre libri a tua scelta nella tabella. Uno di questi deve essere "Il Signore degli Anelli" di "J.R.R. Tolkien", pubblicato nel 1954.

*/

CREATE TABLE IF NOT EXISTS books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(50),
    author VARCHAR(255),
    year_of_publication INT,
    price DECIMAL(10, 2),
    available BOOLEAN
);

INSERT INTO books (title, author, year_of_publication, price, available) 
VALUES 
("Il Signore degli Anelli", "J.R.R. Tolkien", 1954, 4.60, true ),
("Harry Potter e il calice di Fuoco - Delux Edition", "J.K. Rowling", 2000, 123.80, false ),
("Hunger Games", "Suzanne Collins", 2008, 30.90, true );

/* Esercizio 2: Selezione Filtrata (SELECT)

- Obiettivo: Estrarre dati specifici.

- Scrivi una query per recuperare solo il titolo e l' autore di tutti i libri pubblicati dopo l'anno 2000.

- Scrivi una query per trovare tutti i libri che costano meno di 15€, ordinandoli dal più economico al più caro.

*/

SELECT title, author FROM books 
WHERE year_of_publication >= 2000;

SELECT * FROM books
WHERE price < 15 
ORDER BY price ASC;

/* Esercizio 3: Aggiornamento e Manutenzione (UPDATE & DELETE)

- Obiettivo: Modificare i dati esistenti.

- È stato commesso un errore: il libro con id = 1 non è più disponibile. Scrivi lo statement per cambiare lo stato di disponibile a false (o 0).

- Elimina dalla tabella tutti i libri di un autore specifico (scegli tu quale) perché la biblioteca non tiene più le sue opere.

*/

UPDATE books
SET available = false
WHERE book_id = 1;

DELETE FROM books
WHERE author = "J.K Rowling";

-- SELECT * FROM books;


/* Esercizio 4: Aggregazione (Funzioni SQL)

- Obiettivo: Ottenere statistiche.

- Scrivi una query che restituisca il numero totale di libri presenti in biblioteca.

- Scrivi una query per calcolare il prezzo medio dei libri presenti nel database.

*/

# sbahliato
/*SELECT COUNT(*) FROM books; -- 40 books

SELECT SUM(price) FROM books
WHERE price / 40;*/

# corretto
-- 1. Conta quanti libri ci sono
SELECT COUNT(*) AS totale_libri FROM books;

-- 2. Calcola la media corretta (farà tutto lui: somma / numero righe)
SELECT AVG(price) AS prezzo_medio FROM books;

-- 3. Trova il libro più costoso
SELECT MAX(price) AS prezzo_massimo FROM books;

-- ----------------------------------------------------------------------------------

# NUOVI ESERCIZI:
/*1. 

- Crea una nuova tabella chiamata categories:

- category_id: INT, Primary Key, Auto Increment.

- name: VARCHAR(50).

- Poi, aggiungi una colonna alla tua tabella books esistente

*/

CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(50)
);

ALTER TABLE books ADD COLUMN category_id INT;

/*
2. Inserisci i dati
- Inserisci tre categorie: 'Fantasy', 'Classici', 'Distopico'.

- Collega i libri esistenti:

- Imposta category_id = 1 (Fantasy) per "Il Signore degli Anelli".

- Imposta category_id = 3 (Distopico) per "Hunger Games".

*/

INSERT INTO categories (category_name)
VALUES
("Dystopian"),
("Fantasy"),
("Classics");


-- dobbiamo fare in modo che in category_id in books utilizzino questi 3 id di categories:

-- Assegna 'Fantasy' (ID 2 nel tuo caso) al Signore degli Anelli
UPDATE books 
SET category_id = 2 
WHERE title = 'Il Signore degli Anelli';

-- Assegna 'Dystopian' (ID 1 nel tuo caso) a Hunger Games
UPDATE books 
SET category_id = 1 
WHERE title = 'Hunger Games';

/* 3. La Grande Query (INNER JOIN)

- L'obiettivo è ottenere una tabella che mostri il titolo del libro e il nome della sua categoria accanto, invece del semplice numero dell'ID.

*/

SELECT DISTINCT books.title, books.author, categories.category_name
FROM books
INNER JOIN categories ON books.category_id = categories.category_id;

/*
- Join con le funzioni di aggregazione (Esercizio 4) e il raggruppamento.

- Obiettivo: Scrivi una query che ti restituisca il nome della categoria e il numero di libri associati ad essa.

*/

SELECT categories.category_name, COUNT(books.title) AS numero_libri
FROM books
INNER JOIN categories ON books.category_id = categories.category_id
GROUP BY categories.category_name;

-- ----------------------------------------------------------------------------------

# nuovi esercizi

/*
1. Modifica la Tabella

- Aggiungiamo una colonna data_acquisto alla nostra tabella books per tracciare quando abbiamo comprato questi libri.

*/

ALTER TABLE books ADD COLUMN date_of_purchase DATE;

/*
2. Inserimento Date
- Aggiorna alcuni libri con delle date specifiche (usa il formato 'YYYY-MM-DD'):

- Imposta una data di settimana scorsa per un libro.

- Imposta una data del 2023-05-15 per un altro.

- Imposta la data di oggi per un terzo libro usando la funzione CURDATE().

*/


UPDATE books 
SET date_of_purchase = '2026-03-10' 
WHERE book_id = 1;

UPDATE books 
SET date_of_purchase = '2023-05-15' 
WHERE book_id = 3;

UPDATE books 
SET date_of_purchase = CURDATE() 
WHERE title = 'Hunger Games';


/*
Esercizio 7: Estrarre informazioni dalle date

- Prova a scrivere queste query basandoti sui dati che hai appena inserito:

- 1. Estrarre solo parti della data
A volte non ci serve tutta la data, ma solo l'anno o il mese.

Sfida: Seleziona il title e l'anno di acquisto di tutti i libri.

Suggerimento: Usa YEAR(date_of_purchase).
*/

SELECT title, YEAR(date_of_purchase) FROM books; 

/*
Esercizio 7: Estrarre informazioni dalle date
- 2. Filtrare per "Anzianità"
Vogliamo trovare i libri "vecchi" nel database.

Sfida: Trova tutti i libri acquistati prima del 2025.

Suggerimento: WHERE date_of_purchase < '2025-01-01'.
*/

SELECT title FROM books
WHERE date_of_purchase < '2025-01-01';

/*
Esercizio 7: Estrarre informazioni dalle date
- 3. Calcolare i giorni di possesso (DATEDIFF)
Questa è utilissima. Vogliamo sapere da quanti giorni abbiamo quel libro in biblioteca.

Sfida: Calcola la differenza tra la data di oggi e la data di acquisto.
*/

SELECT title, DATEDIFF(CURDATE(), date_of_purchase) AS last_days
FROM books;

/*
Esercizio 7: Estrarre informazioni dalle date
- 4. Formattazione "Europea"
MySQL di base mostra AAAA-MM-GG. Ma se volessimo vedere GG/MM/AAAA?

- Sfida: Usa DATE_FORMAT per mostrare la data in modo più leggibile per noi.

- Esempio: DATE_FORMAT(date_of_purchase, '%d/%m/%Y').

*/

SELECT title, DATE_FORMAT(date_of_purchase, '%d/%m/%Y') FROM books;


# aggiunta ++
/*

1. Il comando di pulizia (DELETE con JOIN)

- Dato che hai molti duplicati, useremo una query che confronta la tabella books con se stessa. 

- L'idea è: "Se trovi due libri con lo stesso titolo, cancella quello che ha l'ID più alto e tieni solo quello originale (l'ID più basso)".

*/

-- Disattiva temporaneamente la modalità sicura
SET SQL_SAFE_UPDATES = 0;

DELETE b1 FROM books b1
INNER JOIN books b2 
WHERE 
    b1.book_id > b2.book_id AND 
    b1.title = b2.title;

-- Riattiva la modalità sicura
SET SQL_SAFE_UPDATES = 1;

/*

2. Verifica il risultato

- Dopo averlo eseguito, fai una semplice selezione:

*/

SELECT * FROM books;


/*

3. Evitiamo che risucceda (Il Vincolo UNIQUE)

- Per evitare di dover rifare questa pulizia in futuro, possiamo dire a MySQL: "Non permettere mai più di inserire due libri con lo stesso titolo".

*/

ALTER TABLE books ADD UNIQUE (title);



