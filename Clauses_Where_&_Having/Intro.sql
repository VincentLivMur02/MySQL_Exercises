# WHERE e HAVING

/*

- WHERE e HAVING non sono funzioni di aggregazione (come SUM o COUNT), ma sono clausole di filtraggio.

1. La Clausola WHERE (Il Filtro "Prima")
- Il WHERE agisce sulle singole righe della tabella, prima che avvenga qualsiasi calcolo o raggruppamento.

    Esempio: "Prendi solo gli ordini fatti a Milano". SQL scarta tutti gli altri e poi, su quelli rimasti, fa i calcoli.

    Limite: Il WHERE non può vedere il risultato di una funzione di aggregazione. Non puoi scrivere WHERE SUM(totale) > 100 perché in quel momento SQL non ha ancora sommato nulla!

-------------------

2. La Clausola HAVING (Il Filtro "Dopo")
- Il HAVING agisce sui gruppi creati dal GROUP BY. Interviene solo dopo che i calcoli (SUM, AVG, ecc.) sono stati completati.

    Esempio: "Dopo aver sommato le spese di tutti, mostrami solo i clienti che hanno superato i 100€ in totale".

    Forza: È l'unico posto dove puoi filtrare usando i risultati delle funzioni di aggregazione.

-------------------

Per capire l'ordine di esecuzione dobbiamo pensare a una catena di montaggio:

- FROM: Prendi la scatola dei dati.

- WHERE: Scarta i pezzi difettosi (singole righe).

- GROUP BY: Metti i pezzi simili in vari gruppi (raggruppamento).

- FUNZIONI DI AGGREGAZIONE: Conta o somma i pezzi in ogni gruppo.

- HAVING: Tieni solo i gruppi che sono più importanti / utili (filtro sui gruppi).

- SELECT: Ho i risultati.

*/
USE voti;


-- ESEMPIO CON WHERE (Filtra i singoli prodotti)
SELECT categoria_prodotto, COUNT(*)
FROM prodotti
WHERE prezzo > 10 -- Considera solo prodotti che costano più di 10€
GROUP BY categoria_prodotto;

-- ESEMPIO CON HAVING (Filtra le categorie intere)
SELECT categoria_prodotto, COUNT(*)
FROM prodotti
GROUP BY categoria_prodotto
HAVING COUNT(*) > 5; -- Mostra solo le categorie che hanno più di 5 prodotti
