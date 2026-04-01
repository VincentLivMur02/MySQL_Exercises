-- Write a SQL statement to drop the column city from the table locations.

USE mysql_exercises;

ALTER TABLE locations
ADD COLUMN city VARCHAR(50);

ALTER TABLE locations
DROP COLUMN city;

