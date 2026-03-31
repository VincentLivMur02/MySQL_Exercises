/*

1. A cosa servono?
- Funzioni di Aggregazione: Prendono un insieme di valori (una colonna intera o filtrata) e restituiscono un solo valore calcolato.

- GROUP BY: Serve a dividere le righe in "gruppi". Se non lo usi, l'aggregazione avviene su tutta la tabella. Se lo usi, l'aggregazione avviene per ogni gruppo (es. per ogni categoria, per ogni città).


Funzione	Descrizione	                              Esempio
COUNT()	    Conta quante righe ci sono.	              COUNT(*) conta tutto, COUNT(colonna) ignora i NULL.
SUM()	    Somma i valori numerici di una colonna.	  SUM(prezzo) ti dà il totale incassato.
AVG()	    Calcola la media aritmetica.              AVG(voto) ti dà la media della classe. Ignora i NULL.
MAX()	    Trova il valore più alto.	              MAX(data) ti dà l'ordine più recente.
MIN()	    Trova il valore più basso.	              MIN(prezzo) trova l'articolo più economico.

NOTA: MAX e MIN funzionano con le date. Il primo è la data più recente!

NOTA: quando usiamo GROUP BY, tutto ciò che scriviamo nella SELECT deve essere o una funzione di aggregazione (come SUM) o una colonna presente nel GROUP BY. Non puossiamo "mischiare" liberamente!

*/

USE voti;

# FUNZIONI DI AGGREGAZIONE
-- Esempio: Quanti prodotti ci sono in totale?
SELECT COUNT(*) AS totale_prodotti 
FROM prodotti;

-- Esempio: Quanti ordini ha effettuato il cliente numero 1?
SELECT COUNT(*) 
FROM ordini 
WHERE id_cliente = 1;

------------------------------------------------------------

-- Esempio: Qual è l'incasso totale di tutti gli ordini?
SELECT SUM(totale) AS incasso_totale 
FROM ordini;

------------------------------------------------------------

-- Esempio: Qual è la spesa media per ogni ordine?
SELECT AVG(totale) AS spesa_media 
FROM ordini;

------------------------------------------------------------

-- Esempio: Qual è l'ordine più costoso e quello più economico?
SELECT MAX(totale) AS ordine_top, MIN(totale) AS ordine_base 
FROM ordini;

------------------------------------------------------------

#GROUP BY
-- Esempio: Quanti prodotti ci sono PER OGNI categoria?
SELECT categoria_prodotto, COUNT(*) AS quantita
FROM prodotti
GROUP BY categoria_prodotto;

-- Esempio: Quanto ha speso in totale OGNI cliente?
SELECT id_cliente, SUM(totale) AS totale_speso
FROM ordini
GROUP BY id_cliente;




