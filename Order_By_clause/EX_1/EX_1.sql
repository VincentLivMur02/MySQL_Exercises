/*

Obiettivo:
- Voglio vedere un report di tutti i tuoi ordini attuali.

- Mostra l' id_cliente e il totale.

- Ordina i risultati in modo che l'ordine più costoso appaia per primo in alto.

*/

USE voti;

SELECT id_cliente, totale
FROM ordini
ORDER BY totale DESC;

-- Ordinamento Multiplo
-- Basta separare le colonne con una virgola:

ORDER BY colonnaA ASC, colonnaB DESC
