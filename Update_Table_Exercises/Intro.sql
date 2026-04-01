/*

- Il comando UPDATE serve a cambiare il valore di una o più colonne in righe che esistono già. 

- È uno dei comandi più usati in assoluto (pensa a quando cambi la tua password su un sito o aggiorni il tuo profilo).


# La Regola d'Oro: "Il WHERE è il tuo paracadute"

- Se scrivi UPDATE senza WHERE, cambierai il valore a tutte le righe della tabella. 

- Se volevi cambiare il cognome di "Mario" e ti dimentichi il WHERE, trasformerai l'intero database in una tribù di "Mario".

*/

UPDATE nome_tabella
SET colonna1 = nuovo_valore, colonna2 = altro_valore
WHERE condizione;

