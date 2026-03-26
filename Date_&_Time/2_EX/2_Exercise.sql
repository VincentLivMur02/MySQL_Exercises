-- Write a query to display the last day of the month (in datetime format) three months before the current month.

# errore
-- SELECT DATE_SUB(DAY("2026-03-31"), INTERVAL 3 MONTH); 

# corretto
SELECT 
    (SUBDATE(ADDDATE
    (CURDATE(),INTERVAL 1 MONTH), 
    INTERVAL DAYOFMONTH(CURDATE()) DAY))
    AS LastDayOfTheMonth;

/*SELECT 
    -- Calculates the date obtained by adding a specified interval (1 month) to the current date.
    (SUBDATE(ADDDATE 
    -- Adds 1 month to the current date (CURDATE()).
    (CURDATE(),INTERVAL 1 MONTH), 
    -- Subtracts the number of days from the current date to get the last day of the current month.
    INTERVAL DAYOFMONTH(CURDATE()) DAY)) 
    -- Alias for the calculated last day of the month.
    AS LastDayOfTheMonth; 
*/

