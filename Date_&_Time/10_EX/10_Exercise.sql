-- Differenze

-- Obiettivo: Calcola quanti giorni mancano da oggi alla "Scadenza Progetto" (che hai in tabella).

-- Cosa devi fare:

-- Usa la funzione DATEDIFF().

-- Ricorda che DATEDIFF vuole due date: DATEDIFF(data_finale, data_iniziale).

-- Come "data iniziale" usa la funzione che restituisce la data di oggi.

-- Filtra con WHERE per prendere solo l'evento chiamato 'Scadenza Progetto'.

SELECT event_name,
    DATEDIFF("2026-06-15", NOW())
FROM test_events
WHERE event_name = "Scadenza Progetto";