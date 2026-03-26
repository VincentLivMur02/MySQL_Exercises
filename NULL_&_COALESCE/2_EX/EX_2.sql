-- SFIDA B: La media traditrice (AVG)
-- Esegui queste due query e osserva la differenza nei risultati:
USE voti;

SELECT AVG(voto) FROM test_voti; -- 20.0000

SELECT AVG(COALESCE(voto, 0)) FROM test_voti; -- 15.0000 

/*

Hai notato come la media scende da 20 a 15? È esattamente quello che succede quando trasformi un "assente" (NULL) in uno "zero" (0).

*/



