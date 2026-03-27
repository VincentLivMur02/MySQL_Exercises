-- Scrivi una query (senza creare tabelle, solo il testo) per la tabella gara che calcoli il totale Bonus + Rimborso, dove però se il Bonus è NULL deve valere 0
USE voti;

# sbagliato
SELECT premio_sponsor + rimborso_base
AS totale FROM gara
WHERE COALESCE(premio_sponsor, 0);

/*

1. Nella SELECT: abbiamo sommato le colonne "nude". Se premio_sponsor è NULL, NULL + 50 fa sempre NULL.

2. Nel WHERE: Scrivere WHERE COALESCE(premio_sponsor, 0) senza una condizione (tipo = 0 o > 100) in SQL non filtra nulla correttamente e non influisce su come i dati vengono sommati sopra.



Nella griglia c'erano troppi NULL, questo perché nella SELECT stavo facendo premio_sponsor + rimborso_base.

Se uno dei due è NULL, SQL annulla tutto il calcolo. 

Inoltre, ho messo il COALESCE nel WHERE, ma lì non sta aiutando il calcolo della SELECT.

*/


# corretto
SELECT 
    COALESCE(premio_sponsor, 0) + COALESCE(rimborso_base, 0) AS totale 
FROM gara;


/*

Per ottenere un numero reale (e non un NULL) quando sommiamo, il COALESCE deve stare "dentro" l'operazione matematica nella SELECT.

*/









