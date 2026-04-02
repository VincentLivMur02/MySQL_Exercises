/*

Popolare la tabella ordini con nuove righe per la colonna "data ordine"

*/

UPDATE ordini
SET data_ordine = CASE 
    WHEN id_ordine IN (1, 2, 5, 10, 17) THEN CURDATE()             -- Ordini di oggi
    WHEN id_ordine IN (7, 8, 9) THEN '2024-03-15'          
    WHEN id_ordine IN (6, 11, 12, 14) THEN '2022-12-20'      
    ELSE '2024-01-01'                                      -- Tutti gli altri
END;