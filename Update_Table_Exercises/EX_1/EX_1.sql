/*

# Il cambio di identità

- Immaginiamo che il cliente con id_cliente = 1 (Mario) ci chieda di aggiornare il suo nome perché ora vuole apparire come "Mario Rossi".

- Obiettivo:

    - Modifica la tabella clienti.

    - Imposta il nome_cliente a 'Mario Rossi'.

    - Assicurati di prendere solo l'ID 1.

*/

USE voti;

UPDATE clienti
SET nome_cliente = 'Mario Rossi'
WHERE id_cliente = 1;

