-- Write a query to get the first day of the current year.

# Sbagliato
/* SELECT NOW(); */

# Giusto
SELECT 
MAKEDATE( -- Creates a date using the specified year and day.
EXTRACT(YEAR FROM CURDATE()), -- Extracts the year from the current date (CURDATE()).
        1 -- Specifies the day as '1'.
    );
