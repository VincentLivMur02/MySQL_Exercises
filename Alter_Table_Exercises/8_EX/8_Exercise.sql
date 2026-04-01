-- Write a SQL statement to add a primary key for the columns location_id in the locations table.

USE mysql_exercises;

# sbagliato
/*ALTER TABLE locations
MODIFY COLUMN location_id PRIMARY KEY; */

ALTER TABLE locations
DROP COLUMN location_id;

ALTER TABLE locations
ADD PRIMARY KEY ( location_id );


