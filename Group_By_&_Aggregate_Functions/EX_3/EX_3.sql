-- Record di Spesa
/*

-- Voglio sapere per ogni cliente (voglio vedere il suo nome, non solo l'ID) quali sono stati i suoi estremi di spesa.

-- Obiettivo:
Crea un report che mostri:

    - Il nome_cliente.

    - L'importo dell'ordine più alto che ha mai fatto.

    - L'importo dell'ordine più basso che ha mai fatto.

*/

-- Faccio una INNER JOIN per verificare il nome e l'id dei clienti nelle due tabelle ( clienti e ordini )
SELECT clienti.id_cliente, clienti.nome_cliente
FROM clienti
INNER JOIN ordini ON clienti.id_cliente = ordini.id_cliente;

-- faccio il report di ogni cliente
SELECT nome_cliente,
MAX(totale) AS ordine_prezzo_maggiore,
MIN(totale) AS ordine_prezzo_minore
FROM clienti
JOIN ordini ON clienti.id_cliente = ordini.id_cliente
GROUP BY clienti.id_cliente, nome_cliente;


