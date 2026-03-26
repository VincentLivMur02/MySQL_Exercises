-- Creazione del nuovo Database e della Tabella

CREATE DATABASE IF NOT EXISTS date_time_practice;
USE date_time_practice;

CREATE TABLE test_events (
    id INT AUTO_INCREMENT PRIMARY KEY,
    event_name VARCHAR(100),
    event_date DATE,           -- Solo data: YYYY-MM-DD
    event_timestamp DATETIME   -- Data e ora: YYYY-MM-DD HH:MM:SS
);

INSERT INTO test_events (event_name, event_date, event_timestamp) VALUES
('Capodanno 2024', '2024-01-01', '2024-01-01 00:00:01'),
('Oggi', CURDATE(), NOW()),
('Scadenza Progetto', '2026-06-15', '2026-06-15 18:30:00'),
('Evento Passato', '2023-12-25', '2023-12-25 12:00:00'),
('Meta Anno', '2026-07-02', '2026-07-02 09:15:00');

-- Scrivi una query per estrarre solo l'anno e il nome del mese dalla colonna event_name della tabella test_events. Rinomina le colonne come "Anno_Inizio" e "Mese_Inizio".

SELECT 
    event_name,
    YEAR(event_date) AS Anno_Evento,
    MONTHNAME(event_date) AS Mese_Testo
FROM test_events;
