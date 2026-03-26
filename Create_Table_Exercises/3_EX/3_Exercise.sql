-- 3. Write a MySQL query to create the structure of a table dup_countries similar to countries. 

CREATE TABLE dup_countries (
    country_id CHAR(2),
    country_name VARCHAR(255),
    region_id DECIMAL(10,0)
);

DROP TABLE dup_countries;

CREATE TABLE dup_countries
LIKE countries;