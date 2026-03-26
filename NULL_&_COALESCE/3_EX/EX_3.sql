-- SFIDA C: Contare i dati
-- Prova a usare COUNT:
USE voti;

SELECT COUNT(*) FROM test_voti; -- (Conta le righe totali)

SELECT COUNT(voto) FROM test_voti; -- (Conta solo chi ha un voto fisico)

/*

COUNT(voto) ti restituisce 3 perché Vincenzo ha NULL, e i NULL sono invisibili per il conteggio di colonna. Correttissimo.

*/