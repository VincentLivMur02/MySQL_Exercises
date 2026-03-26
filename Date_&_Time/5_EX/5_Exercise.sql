-- Write a query to display the current date in the following format.
-- Sample output: Thursday 4th September 2014 00:00:00


# Sbagliato
/*
SELECT 
    MAKEDATE(
        EXTRACT(DAYOFWEEK (NOW()) )
    );
*/

# Corretto

-- This SQL query formats the current date and time in a specific format.
SELECT 
date_format( -- Formats a date and time value according to the specified format.
CURDATE(), -- Retrieves the current date using the CURDATE() function.
        '%W %D %M %Y %T' -- Specifies the desired format for the date and time.
    );

    
