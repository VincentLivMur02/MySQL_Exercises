-- Write a SQL statement to drop the existing primary from the table locations on a combination of columns location_id and country_id.

USE mysql_exercises;

ALTER TABLE locations
DROP PRIMARY KEY;