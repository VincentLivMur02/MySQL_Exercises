# Focus sulla WHERE clause
/*

- In questo esercizio devi filtrare i dati prima che avvenga qualsiasi calcolo. Immagina di voler analizzare solo una fetta specifica del tuo business.

- Obiettivo:
    - Prendi la tabella ordini. 
    
    - Voglio sapere qual è la spesa media (AVG) e il totale speso (SUM), ma solo per gli ordini che appartengono al id_cliente numero 1.

    - Regola: Non voglio vedere gli altri clienti, solo i calcoli relativi all'ID 1.

*/

SELECT AVG(totale), SUM(totale)
FROM ordini
WHERE id_cliente = 1;