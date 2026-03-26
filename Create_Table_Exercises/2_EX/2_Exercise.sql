-- 2. Write a MySQL query to create a simple table countries including columns country_id, country_name and region_id which is already exists.

CREATE TABLE countriesDup (
    country_id CHAR(2),
    country_name VARCHAR(255),
    region_id DECIMAL(10,0)
);

DROP TABLE countriesdup;

CREATE TABLE IF NOT EXISTS countries (
    country_id CHAR(2),
    country_name VARCHAR(255),
    region_id DECIMAL(10,0)
);