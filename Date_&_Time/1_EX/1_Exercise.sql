-- Write a query to display the first day of the month (in datetime format) three months before the current month.
/*

Sample current date : 2014-09-03
Expected result : 2014-06-01

*/

-- This SQL query calculates a date that is three months prior to the current date.

SELECT 
date(
      (
        ( PERIOD_ADD -- Calculates a period by adding a specified number of months to a given period.

        ( EXTRACT
            
            ( YEAR_MONTH -- Extracts the year and month from the current date (CURDATE()).
                FROM CURDATE() -- Specifies the current date.

            ) 
        ,-3) *100 )+1 -- Subtracts three months from the current date, then multiplies by 100 to convert it to a period, and finally adds 1 to convert it back to a date.
    )   
); 