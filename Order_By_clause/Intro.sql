/*

Come funziona l'ordinamento
- ORDER BY agisce alla fine di tutto. Puoi ordinare per numeri, per date o alfabeticamente.

    - ASC (Ascending): Ordina dal più piccolo al più grande (A-Z, 1-100). È il valore predefinito: se non scrivi nulla, SQL usa questo.

    - DESC (Descending): Ordina dal più grande al più piccolo (Z-A, 100-1).

*/

-- La sintassi in breve
-- Si mette sempre alla fine della query (dopo il WHERE, dopo il GROUP BY e dopo l' HAVING).

SELECT colonna1, colonna2
FROM tabella
ORDER BY colonna1 DESC;



