-- Write a SQL statement to add a column region_id after state_province to the table locations.

USE mysql_exercises;

ALTER TABLE locations
ADD COLUMN state_province VARCHAR(255);

ALTER TABLE locations
DROP COLUMN region_id;

ALTER TABLE locations
ADD region_id INT AFTER state_province;