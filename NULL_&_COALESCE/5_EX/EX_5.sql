-- Messaggi Personalizzati (CONCAT + COALESCE)
-- In SQL, se provi a unire una stringa a un NULL, l'intero risultato diventa NULL.
-- 'Ciao ' + NULL $\rightarrow$ NULL

-- Obiettivo: Crea un saluto per ogni utente. Se l'utente ha un soprannome, usa quello (es. "Ciao Ale"). Se non ce l'ha, usa il nome di battesimo (es. "Ciao Beatrice").

-- Suggerimento: Usa la funzione per unire le stringhe (es. CONCAT o || a seconda del tuo DB) insieme a COALESCE.

USE voti;

-- Creazione nuova tabella
CREATE TABLE utenti (
    nome_utente VARCHAR(50),
    soprannome_utente VARCHAR(50)
);

-- Inserimento dati
INSERT INTO utenti (nome_utente, soprannome_utente)
VALUES
("Giovanni", "O' Bell"),
("Geppino", NULL),
("Laura", "Lara Croft"),
("Jimmy", "Gym Bruh"),
("Ariel", NULL),
("Sofia", NULL);

-- Creazione del saluto per ogni utente
SELECT CONCAT(
    "Ciao ",
    COALESCE(soprannome_utente, nome_utente) -- "prendo soprannome_utente se non c'è prendo nome"
) AS saluto_utente
FROM utenti;


-- Cosa sarebbe accaduto se non avessi inserito alcuni nomi di battsimo risultanti come NULL, e avassi invertito i valori nel COALESCE?

/*

Se avessi scritto COALESCE(nome_utente, soprannome_utente), SQL avrebbe preso sempre il nome di battesimo (perché quello non è mai NULL) e non avresti mai visto i bellissimi soprannomi come "O Bell" o "Gym Bruh". 

Il COALESCE si ferma al primo valore utile che trova.

*/

