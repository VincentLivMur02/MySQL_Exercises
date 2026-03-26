-- Filtro per Giorno della Settimana

-- Obiettivo: Trova tutti gli eventi nella tabella test_events che cadono di Lunedì.

-- Cosa devi fare:

-- Seleziona tutte le colonne (*).

-- Usa una clausola WHERE.

-- Applica la funzione DAYNAME() oppure WEEKDAY() sulla colonna event_date.

SELECT * FROM test_events 
WHERE DAYNAME(event_date) = "Monday";

-- COUNT(*) mi da solo il totale degli eventi

