-- Visualizza event_name e event_date, ma trasforma la data nel formato "Giorno NomeMese Anno" (esempio: 24 March 2026).

-- Usa la funzione DATE_FORMAT(event_date, '...').

-- %d = Giorno

-- %M = Nome Mese (esteso)

-- %Y = Anno a 4 cifre

SELECT event_name,
    DATE_FORMAT(event_date, '%d %M %Y')
FROM test_events;