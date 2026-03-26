-- 5. Write a MySQL query to create a table countries set a constraint NOT NULL.

CREATE TABLE IF NOT EXISTS countries(
    country_id CHAR(2) NOT NULL,
    country_name VARCHAR(255) NOT NULL,
    region_id DECIMAL(10,0) NOT NULL
);