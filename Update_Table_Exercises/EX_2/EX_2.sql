/*

# Promozione Speciale

- SQL ci permette di fare calcoli matematici direttamente nel SET. 

- Supponiamo che vogliamo fare un regalo ad Andrea (id_cliente = 17). 

- Vuogliamo aumentare il valore del suo ordine più costoso di 10 euro come "bonus fedeltà".

- Obiettivo:

    - Modifica la tabella ordini.

    - Imposta il totale = totale + 10.

    - Usa il WHERE per colpire l'ordine specifico (usa l' id_ordine se lo conosci, o l'accoppiata cliente + valore).

*/

USE voti;

UPDATE ordini
SET totale = totale + 10
WHERE id_ordine = 17;