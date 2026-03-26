-- Write a SQL statement to change the name of the column state_province to state, keeping the data type and size same.

USE mysql_exercises;

ALTER TABLE locations
RENAME COLUMN state_province TO state;

