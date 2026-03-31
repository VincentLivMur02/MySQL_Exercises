/*

1. DELETE:
- Il comando DELETE serve per eliminare singole righe che rispettano una condizione. È il comando più comune e "sicuro".

- Peculiarità: Se non metti il WHERE, cancella tutto il contenuto della tabella riga per riga (molto lento su tabelle enormi).

- Log: Il database annota ogni singola riga eliminata (così puoi tornare indietro se usi le "transazioni").

*/

-- Esempio
-- DELETE FROM ordini 
-- WHERE id_cliente IS NULL;


/*

2. TRUNCATE:
- TRUNCATE serve per svuotare completamente una tabella all'istante. Non guarda in faccia a nessuno: elimina tutto il contenuto ma mantiene intatta la struttura (le colonne rimangono lì).

- Peculiarità: È velocissimo perché non cancella riga per riga, ma "resetta" lo spazio occupato dalla tabella.

- Effetto collaterale: Resetta i contatori AUTO_INCREMENT. Se avevi l'ordine 100 e fai TRUNCATE, il prossimo ordine ricomincerà da 1.

*/

-- Esempio
-- TRUNCATE TABLE ordini;


/*

3. DROP:
- DROP elimina tutto: i dati, le colonne, gli indici e la tabella stessa. 

- È come se la tabella non fosse mai esistita.

*/

-- Esempio
-- DROP TABLE ordini;

