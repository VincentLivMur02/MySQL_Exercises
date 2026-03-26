# 1. Funzioni per ottenere il Tempo Corrente
-- Queste funzioni servono per catturare il momento esatto in cui viene eseguita la query.


-- Ottiene data e ora completa (YYYY-MM-DD HH:MM:SS)
SELECT NOW(); 

-- Ottiene solo la data corrente (YYYY-MM-DD)
SELECT CURDATE(); 

-- Ottiene solo l'ora corrente (HH:MM:SS)
SELECT CURTIME(); 

-- Simile a NOW(), ma riflette l'ora esatta di esecuzione della funzione specifica
SELECT SYSDATE();


------------------------------------------------------


# 2. Funzioni di Estrazione (Scomporre la data)
-- Utili per filtrare i dati (es. "tutti i nati a Gennaio" o "tutte le vendite del lunedì").


-- Estrae l'anno (es. 2026)
SELECT YEAR('2026-03-24'); 

-- Estrae il numero del mese (1-12)
SELECT MONTH('2026-03-24'); 

-- Estrae il nome del mese (es. 'March')
SELECT MONTHNAME('2026-03-24'); 

-- Estrae il giorno del mese (1-31)
SELECT DAY('2026-03-24'); 
-- SELECT DAYOFMONTH('2026-03-24');  uguale a DAY('2026-03-24')

-- Estrae il nome del giorno (es. 'Tuesday')
SELECT DAYNAME('2026-03-24'); 

-- Indice del giorno della settimana (1 = Domenica, 2 = Lunedì, ecc.)
SELECT DAYOFWEEK('2026-03-24'); 

-- Numero della settimana nell'anno (1-53)
SELECT WEEK('2026-03-24'); 

-- Numero del trimestre (1-4)
SELECT QUARTER('2026-03-24');


-----------------------------------------


# 3. Funzioni di Calcolo (Aggiungere/Sottrarre)
-- Fondamentali per gestire scadenze o periodi di tempo.


-- Aggiunge tempo (es. aggiunge 7 giorni alla data attuale)
SELECT DATE_ADD(NOW(), INTERVAL 7 DAY); 

-- Sottrae tempo (es. toglie 1 mese alla data attuale)
SELECT DATE_SUB(NOW(), INTERVAL 1 MONTH); 

-- Differenza in GIORNI tra due date
SELECT DATEDIFF('2026-04-01', '2026-03-24'); 

-- Differenza tra due orari (formato HH:MM:SS)
SELECT TIMEDIFF('15:30:00', '14:00:00'); 

-- Differenza potente: puoi scegliere l'unità (es. differenza in MESI)
SELECT TIMESTAMPDIFF(MONTH, '2026-01-01', '2026-03-24');


----------------------------------------------


# 4. Funzioni di Formattazione e Conversione
-- Per trasformare le date in stringhe leggibili (es. stile italiano) o viceversa.


-- Da data a stringa personalizzata (es. '24/03/2026')
SELECT DATE_FORMAT(NOW(), '%d/%m/%Y'); 

-- Da stringa a oggetto DATA (fondamentale per inserimenti manuali)
SELECT STR_TO_DATE('24-03-2026', '%d-%m-%Y'); 

-- Restituisce l'ultimo giorno del mese della data passata
SELECT LAST_DAY('2026-02-01'); -- Restituirà 2026-02-28


---------------------------------------------


# 5. Funzioni "Speciali"
-- Funzioni per gestire timestamp Unix o creare date da zero.


-- Crea una data dall'anno e dal numero del giorno dell'anno (1-366)
-- Esempio: il 60° giorno del 2026
SELECT MAKEDATE(2026, 60); 

-- Converte un timestamp numerico (Unix) in formato data leggibile
SELECT FROM_UNIXTIME(141267200); 

-- Converte una data in un timestamp numerico (secondi dal 1970)
SELECT UNIX_TIMESTAMP(NOW());