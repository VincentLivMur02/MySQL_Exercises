/*

- Il cliente Sara (ID 2) ha deciso di annullare il suo ordine più piccolo per farne uno più grande.

- Obiettivo:

    - Trova: Identifica l'ordine di Sara (ID 2) che ha il totale più basso.

    - Aggiorna: Per quell'ordine specifico, cambia il totale portandolo a 500 euro.

    - Verifica: Mostra una lista ordinata per totale (dal più grande al più piccolo) dove si veda il nome del cliente e il totale dell'ordine, così da confermare che Sara sia ora in cima.

*/

USE voti;

UPDATE ordini
SET totale = 500
WHERE id_cliente = 2;

SELECT clienti.nome_cliente, ordini.totale
FROM ordini
JOIN clienti ON ordini.id_cliente = clienti.id_cliente
ORDER BY ordini.totale DESC;

# Sara è al secondo posto, Martina ha speso di più. Per risolvere l'esercizio, utilizzo un nuovo UPDATE
UPDATE ordini
SET totale = 450
WHERE id_cliente = 12;

# Ora Sara è al al primo posto!

