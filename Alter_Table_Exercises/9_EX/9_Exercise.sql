-- Write a SQL statement to add a primary key for a combination of columns location_id and country_id.

USE mysql_exercises;

ALTER TABLE locations
ADD PRIMARY KEY (location_id, country_id);