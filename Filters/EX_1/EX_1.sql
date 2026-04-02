/*

- Obiettivo:

    - Voglio vedere il nome del cliente e il totale.

    - Filtra solo gli ordini che hanno un totale compreso tra 20 e 150 euro.

    - Filtra solo i clienti il cui nome contiene la lettera 'a' (es. Sara, Andrea, Martina, Mario Rossi...).

    - Ordina per totale dal più alto al più basso.

    - Mostra solo i primi 5 risultati.

*/


USE voti;

SELECT clienti.nome_cliente, ordini.totale
FROM ordini
JOIN clienti ON ordini.id_cliente = clienti.id_cliente 
WHERE 
    ordini.totale BETWEEN 20 AND 150 
    AND nome_cliente LIKE '%a%'
ORDER BY ordini.totale DESC
LIMIT 5;    

/*

# Un piccolo trucco da "Ninja" per il futuro
- Hai usato LIKE '%a%'. Sapevi che le wildcard possono essere messe anche in modo più specifico?

    - Se avessi voluto solo chi inizia per A: LIKE 'a%' (avresti visto solo Alessia).

    - Se avessi voluto solo chi finisce per a: LIKE '%a' (avresti visto Sara e Alessia, ma non Paolo).

*/
