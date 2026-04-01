-- Write a SQL statement change the data type of the column country_id to integer in the table locations.
USE mysql_exercises;

ALTER TABLE locations
ADD COLUMN country_id INT;

ALTER TABLE locations
DROP COLUMN country_id;

ALTER TABLE locations
ADD COLUMN country_id INT;

ALTER TABLE locations
MODIFY COLUMN country_id INT;

