-- SFIDA A: Il problema del calcolo matematico
-- Prova a calcolare il "Voto Finale" sommando Voto + Bonus.
USE voti;

SELECT studente, voto + bonus FROM test_voti;

-- Cosa succede? Noterai che per Vincenzo e Roberta il risultato è NULL. Perché? Perché Valore + NULL = NULL. 

-- Usa COALESCE per fare in modo che se il Bonus è NULL venga trattato come 0, e se il Voto è NULL venga trattato come 0.


-- sbagliato
-- SELECT COALESCE(bonus IS NULL = 0, voto IS NULL = 0) FROM test_voti; 

-- corretto
SELECT 
    studente, 
    COALESCE(voto, 0) + COALESCE(bonus, 0) AS voto_finale
FROM test_voti;

/*

Perché si scrive così?

COALESCE(voto, 0): "Prendi il voto, ma se è NULL usa 0".

+: Ora che abbiamo numeri sicuri (niente più NULL), possiamo sommarli.

COALESCE(bonus, 0): "Prendi il bonus, ma se è NULL usa 0".

*/

