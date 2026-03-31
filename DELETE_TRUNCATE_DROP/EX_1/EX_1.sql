/*

Obiettivo:
- Cancella dalla tabella ordini tutti i record dove il totale è minore di 5 euro. 

- Sono ordini troppo piccoli che non vogliamo più tenere nel database.

*/

DELETE FROM ordini
WHERE totale < 5 OR totale IS NULL;

