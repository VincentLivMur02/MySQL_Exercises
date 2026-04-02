/*

Mostra la data dell'ordine e una nuova colonna chiamata scadenza_pagamento che sia esattamente 30 giorni dopo la data dell'ordine.

*/

SELECT data_ordine, DATE_ADD(data_ordine, INTERVAL 30 DAY) AS scadenza_pagamento
FROM ordini;





