/*

# LIMIT, BETWEEN, LIKE e le Wildcards

- Si usano nella clausola WHERE (tranne il LIMIT che va in fondo) per pescare i dati non solo in base a un'uguaglianza secca, ma in base a intervalli o somiglianze.

-- 1. BETWEEN: L'operatore "Incluso tra..."
Si usa per filtrare valori all'interno di un intervallo (numeri o date). È molto più leggibile di usare > 10 AND < 50.

Esempio: Trova gli ordini che costano tra i 50 e i 200 euro.

*/

SELECT * FROM ordini 
WHERE totale BETWEEN 50 AND 200;


/*

-- 2. LIKE e le WILDCARDS: Il "Cerca nel testo"
Il LIKE si usa con due simboli speciali (le Wildcards) per cercare pezzi di parole:

    - % : Rappresenta zero, uno o tanti caratteri qualsiasi.

    - _ : Rappresenta esattamente un carattere.

- Esempi pratici:

    - WHERE nome LIKE 'A%' → Nomi che iniziano con A (Andrea, Alessia).

    - WHERE nome LIKE '%i' → Nomi che finiscono con i (Luigi, Mario Rossi).

    - WHERE nome LIKE '%ar%' → Nomi che contengono "ar" (Mario, Sara, Martina).

*/


SELECT nome_cliente
FROM clienti
WHERE nome_cliente LIKE 'A%';

SELECT nome_cliente
FROM clienti
WHERE nome_cliente LIKE '%i';

SELECT nome_cliente
FROM clienti
WHERE nome_cliente LIKE '%ar%';

SELECT nome_cliente
FROM clienti
WHERE nome_cliente LIKE 'Pa_lo';


/*

-- 3. LIMIT: Il "Taglia-risultati"
- Come abbiamo anticipato, il LIMIT va sempre per ultimo. 

- Dice al database: "Dammi solo le prime X righe". È fondamentale per le classifiche o per non impallare il PC se hai milioni di righe.

- Esempio: Il podio dei primi 3 ordini più costosi.

*/

SELECT * FROM ordini 
ORDER BY totale DESC 
LIMIT 3;






