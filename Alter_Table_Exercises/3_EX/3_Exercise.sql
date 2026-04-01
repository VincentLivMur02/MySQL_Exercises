-- Write a SQL statement to add a column region_id to the table locations.
USE mysql_exercises;

CREATE TABLE locations (
    id INT PRIMARY KEY AUTO_INCREMENT
);

ALTER TABLE locations
ADD COLUMN region_id VARCHAR(255);

ALTER TABLE locations
MODIFY COLUMN region_id INT;

DROP TABLE locations;

CREATE TABLE locations(
    id INT PRIMARY KEY AUTO_INCREMENT
);
