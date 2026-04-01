/*

Ordinamento Alfabetico e Multiplo
- Spesso i report devono essere ordinati prima per "categoria" e poi per "valore".

- Obiettivo:
    - Voglio un report che usi la JOIN per mostrare i nomi dei clienti e il totale dei loro ordini.

    - Ordina i risultati in modo alfabetico per nome_cliente (dalla A alla Z).

    - Ma attenzione: Se un cliente ha fatto più ordini (come Mario), i suoi ordini devono essere ordinati tra di loro dal più costoso al meno costoso.
*/

USE voti;

SELECT ordini.totale, clienti.nome_cliente 
FROM ordini 
JOIN clienti
ORDER BY nome_cliente, totale DESC;

/*

Ci sono ripetizioni...

Questo perchè non abbiamo usato una funzione di aggragazione che ci aiuti ad evitarle...

In questo caso, è come se stessi leggendo il "registro vendite" riga per riga

*/