-- Calcolo Scadenze (Intervalli)
-- Passiamo a qualcosa di più dinamico. Spesso nei database bisogna calcolare date future (scadenze, reminder, rinnovi).

-- Obiettivo: Immagina che ogni evento nella tabella test_events debba avere una "Revisione di Controllo" esattamente 3 mesi e 10 giorni dopo la sua event_date.

-- Cosa devi fare:

-- Seleziona event_name e event_date.

-- Crea una terza colonna calcolata usando la funzione DATE_ADD().

-- Chiama questa colonna data_revisione usando un alias (AS).

# sbagliato 
/* 

SELECT event_name,
DATE_ADD(event_date, INTERVAL 3 MONTH, event_date INTERVAL 10 DAY) AS revision_date
FROM test_events; 

*/

# corretto
/*

SELECT event_name, 
    event_date + INTERVAL 3 MONTH + INTERVAL 10 DAY AS revision_date
FROM test_events;

*/

SELECT event_name, 
    DATE_ADD(DATE_ADD(event_date, INTERVAL 3 MONTH), INTERVAL 10 DAY) AS revision_date
FROM test_events;



