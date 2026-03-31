/*

-- Pulizia Definitiva
- Il DROP è il comando più "pericoloso" perché non torna indietro (a meno di non avere un backup). Si usa quando una tabella non serve più al progetto.

-- Obiettivo:
- Immagina che la colonna che avevi creato prima (ordini_effettuati) non ti serva più, o meglio, che l'intera tabella test_pulizia creata nell'esercizio precedente sia ormai inutile.

- Elimina definitivamente la tabella test_pulizia dal tuo database.

- Prova a fare una SELECT su quella tabella subito dopo.

*/

DROP TABLE test_pulizia;

SELECT * FROM test_pulizia;

