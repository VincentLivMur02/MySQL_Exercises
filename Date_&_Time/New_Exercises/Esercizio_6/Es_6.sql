/*

Supponiamo che oggi sia una data di controllo. Calcola quanti giorni sono passati tra la data dell'ordine e oggi.

*/

SELECT id_ordine, DATEDIFF(CURDATE(), data_ordine) AS giorni_passati
FROM ordini;